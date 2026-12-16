% EMS for a grid-connected microgrid (PV, battery, load and grid)
% Finds the battery and grid power that give the lowest daily electricity bill,
% with linear programming. Needs MATLAB with the Optimization Toolbox.
%
% Authors: Melaku ADHANA and Henok DIRESS, Grenoble INP - Ense3, 2026
%
% Input file InputData_Day.xlsx, one row per hour:
%   column 1: hour, column 2: load (kW), column 3: PV power per kW installed (0 to 1),
%   column 4: purchase price (c€/kWh)
% The file in this folder is an example with invented values.

close all; clc;

InputData = readtable('InputData_Day.xlsx'); 

% Simulation Parameters
Pload=InputData{:,2};  % (kW)
PpvN=InputData{:,3};      % (kW per kW installed)
Ebuy=InputData{:,4};  % (c€/kWh)
Esell=10;         % feed-in tariff for the electricity surplus (c€/kWh)
T=length(Pload);                % Simulation length (-)
dt=1;                           % Time resolution (h)

% Installed Capacities 
Ppv_max=2;     % installed PV in kW
Pbat_max=2;     % Battery maximum charge/discharge power  (kW)
Ebat_max=4;     % Battery rated capacity (kWh)

% Storage Base Parameters
Effbat=0.90;    % Storage efficiency (-)
SOCbat_max=100; % Maximum State of charge (%)
SOCbat_min=0;   % Minimum State of charge (%)
SOCbat_init=20; % Initial State of charge (%)

% Grid Limits
Pgd_imp_max = max(Pload); 
Pgd_exp_max = max(Pload);

% Initial Profiles and costs
Ppv=PpvN*Ppv_max;  % Solar generation profile

Pgd_wo_pv=Pload;                          % grid power profile without solar generation
Cbuy_wo_pv=sum(Pgd_wo_pv.*Ebuy)*dt/100;   % electricity purchase without solar generation (€)
Csell_wo_pv=0;                            % electricity selling without solar generation (€)

Pgd_w_pv=Pload-Ppv;                                % grid power profile with solar generation
Cbuy_w_pv=sum(max(0,Pgd_w_pv).*Ebuy)*dt/100;     % electricity purchase with solar generation (€)
Csell_w_pv=sum(max(0,-Pgd_w_pv).*Esell)*dt/100;  % electricity selling with solar generation (€)

bill_pvonly = Cbuy_w_pv - Csell_w_pv;
bill_wo_pv = Cbuy_wo_pv - Csell_wo_pv;

disp('-------------------------------------------')
disp(['Initial Bill wo solar (€) = ' , num2str(Cbuy_wo_pv - Csell_wo_pv)])
disp(['Initial Bill w solar (€) = ' , num2str(Cbuy_w_pv - Csell_w_pv)])

figure()
subplot(1,2,1),plot([Pload Ppv], 'linewidth', 3)
xlabel('Timestep')
ylabel('input power profiles (kw)')
legend('load','pv')
grid on
subplot(1,2,2),plot([Pgd_wo_pv Pgd_w_pv], 'linewidth', 3)
xlabel('Timestep')
ylabel('grid power (kw)')
legend('without pv','with pv')
grid on

%-------------------------------------------------------------------
%  Optimization Problem and  Variables 
%-------------------------------------------------------------------

EMS = optimproblem;

% Control variables

Pbat_ch = optimvar('Pbat_ch', T, 'LowerBound',0,'UpperBound',Pbat_max);
Pbat_disch = optimvar('Pbat_disch', T, 'LowerBound',0,'UpperBound',Pbat_max);
SOCbat = optimvar('SOCbat', T+1, 'LowerBound',SOCbat_min,'UpperBound',SOCbat_max);
Pgd_imp = optimvar('Pgd_imp', T, 'LowerBound',0,'UpperBound',Pgd_imp_max);
Pgd_exp = optimvar('Pgd_exp', T, 'LowerBound',0,'UpperBound',Pgd_exp_max);

%-------------------------------------------------------------------
%  Objective Function : Minimize €bill = ∑(buy*kWh_imp - sell*kWh_exp)
%-------------------------------------------------------------------

EMS.Objective = dt/100 * (Ebuy(:)'*Pgd_imp - Esell*sum(Pgd_exp));

%-------------------------------------------------------------------
%  Constraints 
%-------------------------------------------------------------------

% Energy Balance / Energy conservation

EMS.Constraints.powerBalance = Pload + (Pbat_ch - Pbat_disch) == Ppv + (Pgd_imp - Pgd_exp);

% Battery SOC Equation

EMS.Constraints.SOCdynamics = optimconstr(T);
for t = 1:T
    EMS.Constraints.SOCdynamics(t) = SOCbat(t+1) == SOCbat(t) + (Effbat*Pbat_ch(t) - (1/Effbat)*Pbat_disch(t))*dt*100/Ebat_max;
end
% Initial SOC

EMS.Constraints.initialSOC = SOCbat(1) == SOCbat_init;
EMS.Constraints.finalSOC = SOCbat(end) >= SOCbat_init;

%-------------------------------------------------------------------
%  Solve Problem and Extract/Plot Results
%-------------------------------------------------------------------
sol = solve(EMS,'Solver','linprog');
bill_opt = computeCost(sol.Pgd_imp, sol.Pgd_exp, Ebuy, Esell, dt);
Ncyc_opt = computeCycles(sol.Pbat_ch, sol.Pbat_disch, Ebat_max, dt);
disp(' ')
disp(['Optimal bill (EMS): €', num2str(bill_opt)])
disp(['Savings vs PV-only: €', num2str(bill_pvonly - bill_opt)])
disp(['Equivalent cycles used: ', num2str(Ncyc_opt)])

figure('Position',[100 100 800 600])
subplot(2,2,1)
plot(1:T, Pload, 1:T, Ppv, 1:T, sol.Pbat_ch-sol.Pbat_disch, 1:T, sol.Pgd_imp-sol.Pgd_exp, 'LineWidth',2)
xlabel('Time (h)'); 
ylabel('Power (kW)')
legend('Load','PV','Battery','Grid'); 
title('Power balance'); 
grid on

subplot(2,2,2)
plot(1:T+1, sol.SOCbat, 'LineWidth',2)
xlabel('Time (h)'); 
ylabel('SOC (%)')
title('Battery SOC'); 
grid on

subplot(2,2,3)
bar(1:T, sol.Pgd_imp); 
hold on
bar(1:T, -sol.Pgd_exp)
xlabel('Time (h)'); 
ylabel('Power (kW)')
title('Grid exchange'); 
legend('Import','Export'); 
grid on

subplot(2,2,4)
bar([bill_wo_pv, bill_pvonly, bill_opt])
set(gca,'XTickLabel',{'No PV','PV only','EMS'})
ylabel('Cost (€)'); 
title('Cost comparison'); 
grid on

%-------------------------------------------------------------------
%  Battery Cycle Limit Sensitivity
%-------------------------------------------------------------------
cycle_limits = [0.1, 0.25, 0.5, 1.0, 2.0];
costs_with_limits = zeros(size(cycle_limits));
cycles_achieved = zeros(size(cycle_limits));

for i = 1:numel(cycle_limits)
    EMS_temp = EMS;
    % original problem
    EMS_temp.Constraints.cycleLimit = sum(Pbat_ch + Pbat_disch)*dt <= 2*Ebat_max*cycle_limits(i);
    sol_i = solve(EMS_temp,'Solver','linprog');

    costs_with_limits(i) = computeCost(sol_i.Pgd_imp, sol_i.Pgd_exp, Ebuy, Esell, dt);
    cycles_achieved(i) = computeCycles(sol_i.Pbat_ch, sol_i.Pbat_disch, Ebat_max, dt);
end

% Sensitivity Plots & Table
figure('Position',[100 100 650 350])
subplot(1,2,1)
plot(cycle_limits, costs_with_limits,'o-','LineWidth',2); 
hold on

yline(bill_opt,'--','No limit','LineWidth',1.5)
xlabel('Max cycles per day'); 
ylabel('Cost (€)')
title('Cost vs cycle limit'); 
grid on

subplot(1,2,2)
plot(cycle_limits, cycles_achieved,'s-','LineWidth',2); hold on
plot(cycle_limits, cycle_limits,'--','LineWidth',1.5)
xlabel('Max cycles per day'); 
ylabel('Cycles used')
title('Used vs allowed'); 
grid on

disp(' ')
disp('MaxCycles   UsedCycles   Cost(€)   ExtraCost(€)')

for i = 1:numel(cycle_limits)
    fprintf('%8.2f   %9.2f   %7.2f   %10.2f\n', cycle_limits(i), cycles_achieved(i), costs_with_limits(i), costs_with_limits(i)-bill_opt);
end

% Helper Functions 
function cost = computeCost(Pgd_imp, Pgd_exp, Ebuy, Esell, dt)
cost = dt/100 * (Ebuy(:)'*Pgd_imp(:) - Esell*sum(Pgd_exp(:)));  % Bill 
end
function Ncyc = computeCycles(Pbat_ch, Pbat_disch, Ebat_max, dt)
throughput = sum(Pbat_ch(:) + Pbat_disch(:)) * dt;              % Total energy throughput (kWh)
Ncyc = throughput / (2*Ebat_max);            % Equivalent full cycles
end

# Optimal Management and Design of Microgrids

Course: Microgrids, SmartGrids, SuperGrids. Grenoble INP - Ense3, February 2026. Team project with Henok Diress.

## Problem

A low-voltage microgrid has a residential load, solar PV, a battery and a grid connection. When should the battery charge and discharge to make the daily electricity bill as low as possible?

## Method

- Energy management system (EMS) written as a linear programming problem in MATLAB (`optimproblem`, `linprog`), with a one-hour time step over one day
- System: 2 kW PV and a 4 kWh / 2 kW battery, with 90 % charging and 90 % discharging efficiency
- Constraints: power balance, battery state of charge, power limits and grid limits
- Second study: a limit on battery cycles per day, to compare cost with battery use

## Results

![Power balance and daily cost with the EMS](figures/ems_power_balance.png)

![Daily cost without PV, with PV only, and with PV and EMS](figures/ems_cost.png)

| Case | Daily cost |
|---|---|
| No PV | about €2.8 (read from the chart) |
| PV only | about €0.9 (read from the chart) |
| PV, battery and EMS | €0.57 |

- The EMS uses about 1.21 battery cycles per day. Allowing more cycles gives no extra saving.
- Below one cycle per day, the limit becomes active and the cost increases. This shows the trade-off between cost and battery ageing.

## Code

[EMS_Connected.m](code/EMS_Connected.m): MATLAB code of the EMS. It needs the Optimization Toolbox.

To run it, keep `EMS_Connected.m` and [InputData_Day.xlsx](code/InputData_Day.xlsx) in the same folder. This Excel file is only an example with invented values, so the costs will be different from the results above.

## Limits

The study uses one day of data and assumes that load and PV are known in advance.

[Back to profile](../../README.md)

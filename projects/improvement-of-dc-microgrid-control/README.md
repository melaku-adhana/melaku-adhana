# Improvement of DC Microgrid Control – Application to Schneider Electric’s Solaris Demonstrator

Master's thesis, March to August 2026, with HES-SO Valais-Wallis (Switzerland) and Schneider Electric (France).

## Abstract

DC microgrids enable the integration of photovoltaic (PV) generation, battery energy storage systems (BESS), electric vehicle (EV) chargers, the utility grid, and other distributed energy resources through a common DC bus. Their operation requires continuous power balancing and DC bus voltage regulation under variations in generation and load demand. Decentralized droop control provides autonomous power regulation based on predefined droop operating points. However, these operating points remain fixed during operation and therefore cannot be dynamically adapted according to time-varying Energy Management System (EMS) information and objectives.

This thesis develops, implements, and validates a hierarchical adaptive droop control method that integrates EMS power setpoints with decentralized droop control. The EMS determines the BESS and Active Front End (AFE) power setpoints, while the secondary control converts these setpoints into voltage shifts that adapt the corresponding droop operating points while preserving the initial droop gains. The local droop controllers remain continuously active, preserving autonomous decentralized operation. When no EMS-based voltage shift is applied, the microgrid operates using the predefined decentralized droop settings. The proposed method is implemented in the Schneider Electric Solaris DC microgrid model, which integrates PV generation, nine BESS units, six EV chargers, and the utility grid through an Interlink (ILC) converter.

The proposed method is evaluated over a 24-hour simulation period in MATLAB/Simulink and compared with conventional decentralized droop control. The simulation results show that hierarchical adaptive droop control enables battery charging during low-tariff periods and improves the utilization of stored energy during periods of high EV charging demand, reducing EV charging curtailment while maintaining the instantaneous microgrid power balance.

Finally, the control architecture is implemented and validated in real time using an M580 PLC-based OPAL-RT Hardware-in-the-Loop (HIL) test bench with Modbus TCP/IP communication. The real-time results closely match the MATLAB/Simulink simulation results, with minor differences mainly due to communication delays between the M580 PLC and the OPAL-RT real-time simulator.

**Keywords:** DC microgrid; decentralized droop control; hierarchical adaptive droop control; energy management system; programmable logic controller (PLC); hardware-in-the-loop (HIL).

## Problem

In a DC microgrid, droop control lets each converter share power by itself, using only the DC bus voltage. It is robust, but its settings are fixed. It cannot use information such as the electricity price or the expected EV charging. How can an energy management system (EMS) guide the microgrid without losing this local control?

## Objectives

- Develop a simple rule-based EMS to determine the BESS and AFE power setpoints based on energy management objectives, PV and EV forecasts, electricity tariffs, and system constraints.
- Develop a hierarchical adaptive droop control method by integrating the EMS, an added secondary control layer, and the updated decentralized adaptive droop control.
- Implement the proposed method in MATLAB/Simulink.
- Compare its performance with the conventional decentralized droop control.
- Implement the control in a PLC and validate it using a PLC-based OPAL-RT HIL implementation.

## System

Simulink model of the 700 V DC microgrid, provided by Schneider Electric:

| Unit | Power |
|---|---|
| Solar PV | 60 kW |
| 9 batteries | 67.5 kW in total |
| Grid converter (AFE) | 50 kW |
| 6 EV chargers | 104 kW in total |

## Method

| Control level | What it does |
|---|---|
| Tertiary: rule-based EMS | Chooses the battery and grid power from PV and EV forecasts, electricity price and battery state of charge |
| Secondary: PLC | Converts these powers into voltage shifts for the droop settings |
| Primary: adaptive droop | Each converter keeps reacting to the DC bus voltage |

If the EMS sends no voltage shift, the microgrid returns to its normal droop settings.

## Results

Comparison over 24 hours between fixed droop (DD) and adaptive droop (AD):

**Power balance**

![Power balance over 24 hours with fixed droop (top) and adaptive droop (bottom)](figures/power_balance.png)

*AFE: grid converter. BESS: batteries. Negative BESS power means that the batteries are charging.*

- **Fixed droop:** the batteries do not charge at night. They run out of energy during the EV peak, and the EV charging power is cut between about 11 h and 13 h
- **Adaptive droop:** the batteries charge from the grid at night, when electricity is cheap (0 h to 3 h and after 21 h), then supply the EV chargers during the day

**Battery state of charge and DC bus voltage**

![Battery state of charge and DC bus voltage with fixed and adaptive droop](figures/soc_and_voltage.png)

- The batteries charge when electricity is cheap, so more energy is ready for the EV charging peak
- Less EV charging power is cut than with fixed droop
- The DC bus voltage stays inside the normal range of 640 to 760 V

Real-time test with a real Modicon M580 PLC in France and an OPAL-RT simulator in Switzerland, connected with Modbus TCP:

![Battery state of charge in simulation and in the real-time test](figures/simulation_vs_hil.png)

The real-time results closely match the simulation. The small differences come mainly from communication delays.

## My contribution

I developed the EMS rules and the secondary control, added them to the existing model, converted the control to PLC code, set up the Modbus communication and ran the real-time tests, with the guidance of my supervisors.

## Limits and next steps

The EMS is simple and uses fixed rules. Next steps are to test a real EMS and to check stability during faults, such as the loss of the grid or of a battery.

The Simulink model and the PLC code are not published here.

[Back to profile](../../README.md)

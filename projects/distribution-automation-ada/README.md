# Advanced Distribution Automation functions (ADA) for the integration of renewable energy

Course: Microgrids, SmartGrids, SuperGrids. Grenoble INP - Ense3, February 2026. Team of two students.

## Problem

In a 14-bus radial distribution network, PV and wind generation push the voltage above the +5 % limit at nodes 12 and 13, while nodes 8 and 9 fall below -5 %. How can all voltages return to the allowed range?

## Method

- Annual simulation with PV and wind profiles to find the critical nodes
- Manual control: transformer tap changers (OLTC) and Volt-Var Control (VVC)
- Optimization in MATLAB with DistFlow equations: peak shaving and minimum reactive power
- Network reconfiguration to reduce losses
- Comparison of simulation with laboratory experiments

## Results

Before control:

![Node voltages before control](figures/voltages_before.png)

After OLTC and VVC:

![Node voltages after OLTC and VVC](figures/voltages_after.png)

| Network reconfiguration | Before | After |
|---|---|---|
| Lowest voltage (pu) | 0.9419 | 0.9899 |
| Highest voltage (pu) | 1.1541 | 1.0576 |
| Losses | 17.9 % | 5.4 % |

- OLTC and VVC together bring all nodes within ±5 %. OLTC alone is not enough.
- Reconfiguration alone leaves node 13 slightly above the limit, so a tap adjustment is still needed.
- Voltage is the main constraint. Line currents stay below about 70 % of their limits in the annual simulations.

[Back to profile](../../README.md)

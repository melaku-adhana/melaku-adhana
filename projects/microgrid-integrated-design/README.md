# Integrated Management and Design

Course: Microgrids, SmartGrids, SuperGrids. Grenoble INP - Ense3, February 2026. Team of two students.

## Problem

What is the best size of solar PV and battery for a house connected to the grid? A larger system lowers the electricity bill but costs more to buy. The best size also depends on how the battery is controlled every hour.

## Method

- Goal: the lowest levelized cost of energy (LCOE), which includes investment, electricity purchases and battery replacement
- First step: a manual sweep of PV power and battery capacity
- Second step: bi-level optimization in MATLAB. The upper level chooses the PV and battery size (`fmincon`), and the lower level is an energy management system (EMS) that schedules the battery.
- Two cases: a summer day and a winter day
- Follow-up of the project [Optimal Management and Design of Microgrids](../microgrid-optimal-management/README.md)

## Results for the summer day

| Design | PV (kW) | Battery | LCOE (c€/kWh) |
|---|---|---|---|
| Grid only | 0 | none | 21.15 |
| First guess | 2.0 | 4 kWh / 2 kW | 22.59 |
| Best design from the manual sweep | 1.5 | none | 15.44 |
| Best design from bi-level optimization | 1.68 | 7.79 kWh / 1.11 kW | 14.91 |

![Power balance on the summer day](figures/summer_power_balance.png)

![Battery state of charge on the summer day](figures/summer_battery_soc.png)

- The optimized design has an LCOE about 30 % lower than using the grid only.
- The first guess is more expensive than the grid, mainly because the battery must be replaced during the project life. Good sizing matters.
- On the winter day there is almost no extra solar energy to store, so the best design uses no battery (LCOE of 18.53 c€/kWh with 1.87 kW of PV).

## Limits

Each case repeats the same day for the whole year, so the real annual cost would be different. A next step is to use a full year of data.

[Back to profile](../../README.md)

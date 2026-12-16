# Modelling and Operation of Electric Grids

Power system laboratories in MATLAB. Grenoble INP - Ense3, February 2026. Team of two students.

## 1. Load flow and voltage regulation

Comparison of voltage regulation strategies on a 5-bus 63/225 kV transmission system, and automatic calculation of the Ybus matrix for a 9-bus network.

| Case | Voltage at the load bus (pu) |
|---|---|
| Starting case | 0.782 |
| Generator voltage +5 % | 0.861 |
| Transformer 1 tap +10 % | 0.932 |
| Transformer 2 tap +10 % | 0.890 |
| Capacitor bank, 0.52 pu | 1.000 |

![Voltage at the load bus for each voltage regulation solution](figures/load_bus_voltage.png)

The capacitor bank was the most effective solution. It is the only one that brings the load voltage back to 1.0 pu.

## 2. Newton-Raphson load flow

Newton-Raphson method written from the equations for a 3-bus system, with and without a generator reactive power limit.

| Generator at bus 2 | Reactive power (pu) | Voltage at bus 2 (pu) | Voltage at the load bus (pu) |
|---|---|---|---|
| No limit | 3.24 | 1.100 | 0.900 |
| Limit of 2.1 pu | 2.10 | 0.999 | 0.816 |

When the generator reaches its reactive limit, it can no longer hold its voltage, and the load voltage falls.

## 3. Three Phase Short Circuit Calculation

Fault currents with the Zbus method and symmetrical components on a 3-bus, 120 kV system (50 MVA base).

| Fault at | Three-phase fault current (pu) |
|---|---|
| Bus 1 | 13.73 |
| Bus 2 | 17.95 |
| Bus 3 | 9.86 |

The fault current is highest where the equivalent impedance is lowest. Single line-to-ground faults were also studied: for a fault at bus 3, the two healthy phases rise to 1.03 pu.

[Back to profile](../../README.md)

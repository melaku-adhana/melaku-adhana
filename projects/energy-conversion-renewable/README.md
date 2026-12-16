# Energy Conversion for Renewable

Simulation laboratories in MATLAB/Simulink. Grenoble INP - Ense3, May 2025. Team of two students.

## 1. Generators running with constant speeds: influence of external distortions

Stability of a synchronous generator connected to the grid.

- **Short circuits:** the generator stays stable when the fault is cleared after 0.11 s. It loses stability in the cases with longer faults. The equal area criterion explains both results.
- **Frequency support:** with droop, the generator helps the grid after a frequency change, and uses only 75 % of its power.
- **Damping:** a higher damping coefficient stops the oscillations faster.

Electrical power with low damping (1.5):

![Electrical power with low damping](figures/low_damping.png)

Electrical power with high damping (5.5):

![Electrical power with high damping](figures/high_damping.png)

## 2. Active filtering

A diode rectifier takes a distorted current from the grid. An active filter injects a current that corrects it. The Park transformation separates the useful current from the harmonics.

| Filter corrects | Effect on the grid current |
|---|---|
| Harmonics | Cleaner waveform, but still not in phase with the voltage |
| Reactive power | In phase with the voltage, but still distorted |
| Both | Close to a sine wave and in phase with the voltage |

[Back to profile](../../README.md)

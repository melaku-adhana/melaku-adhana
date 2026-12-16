# Study MVDC microgrid-based solutions to enhance self-consumption and the resilience of critical railway infrastructure during power outages or disturbances of the PV production

Master 1 internship, HES-SO Valais-Wallis (Grid Lab), Sion, Switzerland, 2025. Individual internship.

## Problem

Switzerland has little free land for large solar farms. Solar panels can be installed along railway lines, but the power must then travel several kilometres. How can a medium-voltage DC (MVDC) network collect this power and connect it with storage, EV charging and the railway?

## Method

- Layout and cable sizing of a linear PV plant along a 5 km railway line
- Comparison of two architectures: MVDC, and LVDC-MVDC
- Modified Nodal Analysis (MNA) in MATLAB to calculate the voltage at each node
- Energetic Macroscopic Representation (EMR) in MATLAB/Simulink to simulate PV with MPPT, battery, grid and EV charging

## Results

- Voltage variation stays within the 3 % design limit in both architectures
- The simulation model combines PV, battery and grid, and was applied to a railway case study

## Publication

Part of this work was developed further in a journal article, where I contributed to the PV string and array layout design and supported the MNA modelling:

B. Guo, **M. Adhana**, D. Blatter, J. Pouget, B. Beuchat, "Layout Design and Network Modeling of Linear PV Power Plant with MVDC Architecture," *Energies*, vol. 19, no. 14, 3231, 2026. [doi:10.3390/en19143231](https://doi.org/10.3390/en19143231)

**Result from the article: voltage rise along the MVDC cable, for three cable sizes**

![Voltage rise along the MVDC cable for 50, 95 and 160 mm2 cables](figures/voltage_along_cable.png)

*Figure 9 of the article, by B. Guo et al., [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).*

At 20 kV, a copper cable of 95 mm² keeps the voltage rise below the recommended limit of 3 %, so this size was selected. With 50 mm², the rise is above 5 %.

The internship report and models are not published here.

[Back to profile](../../README.md)

# Machine Learning Project 1 - Electricity Data Pipeline

Course project. Grenoble INP - Ense3, November 2025. Team project with Anmol Malhotra.

**Code:** [my corrected version in Python](https://github.com/melaku-adhana/electricity-data-pipeline) | [original team project on the university GitLab](https://gricad-gitlab.univ-grenoble-alpes.fr/malhorta/ml_sp_malhotra_adhana)

## Problem

Before training a machine learning model, the data must be collected, cleaned and checked. This project builds that first step for French electricity data.

## Method

Python pipeline (pandas, SQLite, matplotlib) with three data layers:

| Layer | What it does |
|---|---|
| Bronze | Downloads half-hourly data from the Enedis open data API, day by day from January 2021, and stores the raw JSON files |
| Silver | Converts the dates and stores PV, wind and total production in an SQLite database |
| Gold | Calculates minimum and maximum production for each season, and checks for missing days |

The data is the national electricity balance of the Enedis distribution network, from 1 January 2021 to 7 November 2025.

## Results

![Highest PV power each summer in France, 2021 to 2025](figures/pv_summer_peak.png)

- The highest PV power in summer more than doubled, from about 7.8 GW in 2021 to about 17.7 GW in 2025 (values read from the charts)
- PV follows a clear yearly cycle with its peak in spring and summer, while wind is higher in autumn and winter
- The pipeline continues when a request fails, and saves an empty file for that day

## Limits

The project covers data preparation and analysis. It does not include a trained model.

[Back to profile](../../README.md)

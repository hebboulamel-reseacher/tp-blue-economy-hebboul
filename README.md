# tp-blue-economy-hebboul

Reproducible analysis of fish landings (three ports of eastern Algeria, 2019–2023) and sea-surface temperature (five stations, August 2025), made with free software in Google Colab. TP1 of the course Free and Open-Source Software, Master 1 Blue Economy, University 20 August 1955 – Skikda.

## Data
- Source: teaching data, course FOSS for the Blue Economy (class repository hebboulamel-reseacher/blue-economy-data), copied on 11/12/2026
- Licence: CC BY 4.0 (synthetic data made for teaching)
- data/raw/landings.csv: port (landing port), species (scientific name), year (2019–2023), landings_t (landings in tonnes)
- data/raw/station_01.csv to station_05.csv: station (ST01–ST05), date (August 2025), sst_c (sea-surface temperature in °C)
- data/processed/: files made by the code, never edited by hand

## How to rerun
1. Open notebooks/analysis.ipynb in Google Colab (colab.research.google.com › GitHub tab).
2. Runtime › Run all. Section 0 clones this repository, scripts/merge_stations.sh rebuilds data/processed/all_stations.csv, and the notebook writes data/processed/landings_clean.csv and the three figures in figures/.
Without a GH_TOKEN secret the notebook runs read-only and pushes nothing.

## Results
- Skikda lands the most fish over 2019–2023 (7,957.4 t), ahead of Annaba (6,490.9 t) and Collo (4,620.7 t).
- Sardine (Sardina pilchardus) is just over half of the catch in every port (52.4–54.5 %).
- In August 2025, ST04 and ST03 were the warmest stations (mean 27.37 and 27.36 °C, above 27 °C on 20 and 19 days); ST01 was the coolest (26.63 °C).

![Sea-surface temperature by station, August 2025](figures/fig2_sst_boxplot.png)

## Software
Google Colab, December 2026: Python …, pandas …, numpy …, seaborn …, matplotlib … (versions cell in Part E).

## Licences
Code (notebook and Bash script): MIT, see LICENSE. Figures: CC BY 4.0. Data: CC BY 4.0.

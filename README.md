# The Impact of Kraków's Solid-Fuel Ban on PM2.5

![Krakow Smog](images/poland_air_quality.jpg)
<p align="center">
  <a href="https://notesfrompoland.com/2021/01/12/krakow-records-third-worst-air-pollution-in-the-world-as-smog-descends-on-poland/">Krakow Smog</a>
</p>


## Purpose of this Repository
This repository contains an analysis of whether Kraków's 2019 ban on burning coal and wood for home heating reduced air pollution. It combines daily PM2.5 measurements from Poland's Chief Inspectorate of Environmental Protection (GIOŚ) with weather data from Open-Meteo for three Polish cities (Kraków, Warsaw, and Gdańsk) from 2011 to 2025.

Using an interrupted time series modeled with a Gamma generalized linear model, the analysis answers two questions:

1. **Did Kraków's PM2.5 levels begin falling faster after its 2019 solid-fuel ban, after accounting for weather and season?**
2. **Was this change larger than in comparable Polish cities without a ban (Warsaw and Gdańsk)?**

Read the blog post [here](https://karolinasienko.github.io/poland-air-quality/reports/blog-post.html).

## Package Dependencies

* `tidyverse`
* `ggplot2`
* `lubridate`
* `janitor`
* `readxl`
* `knitr`
* `kableExtra`
* `patchwork`

## File Structure

```
poland-air-quality
├── _freeze/
├── _quarto.yml 
├── 01_clean_data.R                     
├── data
    ├── 2011_PM2.5_24g.xlsx
    ├── 2012_PM2.5_24g.xlsx
    ├── 2013_PM2.5_24g.xlsx
    ├── 2014_PM2.5_24g.xlsx
    ├── 2015_PM25_24g.xlsx
    ├── 2016_PM2.5_24g.xlsx
    ├── 2017_PM25_24g.xlsx
    ├── 2018_PM25_24g.xlsx
    ├── 2019_PM25_24g.xlsx   
    ├── 2020_PM25_24g.xlsx
    ├── 2021_PM25_24g.xlsx
    ├── 2022_PM25_24g.xlsx
    ├── 2023_PM25_24g.xlsx
    ├── 2024_PM25_24g.xlsx
    ├── 2025_PM25_24g.xlsx
    ├── open-meteo-50.10N19.90E214m.csv
    ├── open-meteo-52.20N21.00E113m.csv
    └── open-meteo-54.40N18.60E10m.csv      
├── docs
    ├── images
        ├── krakow_smog.webp
        └── poland_map.png
    └── reports
        ├── blog-post_files
        └── blog-post.html
├── images
    ├── krakow_smog.webp 
    ├── poland_air_quality.jpg 
    └── poland_map.png
├── output     
    └── clean_monthly_data.csv          
├── R    
    └── util.R                             
├── README.md   
└── reports
    ├── blog-post.qmd
    └── references.bib
```

## Repository Contents

This repository houses multiple folders and files that are necessary for replicating the analysis.

The `data/` folder is not tracked because of file size. See Data Information & Access to download the raw files.

The `docs/` folder contains the .html file used to create a webpage in GitHub Pages.

The `images` folder contains .png files used in the README and blog section.

The `output/` folder contains `clean_monthly_data.csv`, the cleaned dataset used in the analysis. Each row represents one city in one month from January 2011 to December 2025.

The `R/` folder contains the `util.R` file that contains all the functions used in the analysis.

The `reports/` folder contains a Quarto markdown file that contains all of the analysis and resulting figure as a rendered output. It also contains a `references.bib` file for all the references cited in the the `.qmd`.

The `01_clean_data.R` script cleans and combines the raw data and saves the result as `clean_monthly_data.csv` in the `output/` folder.

## Data Information & Access

The data are not included in this repository. To reproduce this analysis, you can download them from the sources below and save them in a `data/` folder in the project's root directory.

**PM2.5**

Daily PM2.5 data came from the [GIOŚ measurement data bank archive](https://powietrze.gios.gov.pl/pjp/archives). For each year from 2011 to 2025, I downloaded the file "Wyniki pomiarów z [year] roku" ("Measurement results from [year]") and used the daily PM2.5 file (`PM2.5_24g.xlsx`).


**Weather**

Each city's data were downloaded from the [Open-Meteo Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api) using the ERA5-Seamless dataset, which combines ERA5 and ERA5-Land reanalysis. For January 1, 2011 to December 31, 2025, I downloaded hourly wind speed (10 m, in m/s) and daily mean temperature (2 m, in °C), with times in the Polish timezone (Europe/Berlin). The coordinates used were Kraków (50.0614, 19.9366), Warsaw (52.2298, 21.0118), and Gdańsk (54.3523, 18.6491).

The exact queries for each city are linked below:

- [Kraków](https://open-meteo.com/en/docs/historical-weather-api?csv_coordinates=50.06,+19.94%0A52.23,+21.01%0A54.35,+18.65&start_date=2011-01-01&end_date=2025-12-31&daily=temperature_2m_mean&hourly=wind_speed_10m&timezone=Europe%2FBerlin&wind_speed_unit=ms&models=era5_seamless&latitude=50.0614&longitude=19.9366#settings)
- [Warsaw](https://open-meteo.com/en/docs/historical-weather-api?csv_coordinates=50.06,+19.94%0A52.23,+21.01%0A54.35,+18.65&start_date=2011-01-01&end_date=2025-12-31&daily=temperature_2m_mean&hourly=wind_speed_10m&timezone=Europe%2FBerlin&wind_speed_unit=ms&models=era5_seamless&latitude=52.2298&longitude=21.0118#settings)
- [Gdańsk](https://open-meteo.com/en/docs/historical-weather-api?csv_coordinates=50.06,+19.94%0A52.23,+21.01%0A54.35,+18.65&start_date=2011-01-01&end_date=2025-12-31&daily=temperature_2m_mean&hourly=wind_speed_10m&timezone=Europe%2FBerlin&wind_speed_unit=ms&models=era5_seamless&latitude=54.3523&longitude=18.6491#settings)



## Authors & Contributors
Author: [Karolina Sienko](https://github.com/karolinasienko)

Contributors: Max Czapanskiy & Sloane Stephenson


## References

*Anti-Smog Resolution*. 2026. Małopolska w zdrowej atmosferze. https://powietrze.malopolska.pl/en/anti-smog-resolution/.

European Commission. 2023. *Kraków – Air Protection*. Https://environment.ec.europa.eu/topics/urban-environment/european-green-capital-award/citizen-diaries/krakow-air-protection_en.

Główny Inspektorat Ochrony Środowiska. n.d. *Bank Danych Pomiarowych [Measurement Data Bank]*. [Data set]. https://powietrze.gios.gov.pl/pjp/archives.

Hersbach, Bell, H. 2023. *ERA5 Hourly Data on Single Levels from 1940 to Present*. ECMWF. https://doi.org/10.24381/cds.adbb2d47.

Horton, Daniel E., Harshvardhan, and Noah S. Diffenbaugh. 2012. “Response of Air Stagnation Frequency to Anthropogenically Enhanced Radiative Forcing.” *Environmental Research Letters* 7 (4): 044034. https://doi.org/10.1088/1748-9326/7/4/044034.

IQAir. 2026. *World’s Most Polluted Countries*. Https://www.iqair.com/me/world-most-polluted-countries.

Ministry of Climate and Environment. 2020. *Clean Air 2.0 Programme Launched*. Government of Poland. https://www.gov.pl/web/climate/clean-air-20-programme-launched.

Muñoz Sabater, J. 2019. *ERA5-Land Hourly Data from 2001 to Present*. ECMWF. https://doi.org/10.24381/CDS.E2161BAC.

National Weather Service. 2024. *Wind*. National Oceanic and Atmospheric Administration (NOAA). https://www.weather.gov/pqr/wind.

Partington, Richard. 2026. “Poland’s ’Solidarity’ Push for EU Energy Resilience in Face of Russian Aggression.” *The Guardian*, October 7. https://www.theguardian.com/world/2026/oct/07/poland-solidarity-eu-energy-resilience-russian-aggression-economy.

Zareba, M., E. Weglinska, and T. Danek. 2024. “Air Pollution Seasons in Urban Moderate Climate Areas Through Big Data Analytics.” *Scientific Reports* 14: 3058. https://doi.org/10.1038/s41598-024-52733-w.

Zippenfenig, Patrick. 2023. *Open-Meteo.com Weather API*. Released. https://doi.org/10.5281/zenodo.7970649.

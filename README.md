# PM2.5 Concentrations in Polish Cities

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

* Daily PM2.5 levels in Krakow, Warsaw, and Gdansk from 2011-2025: [GIOS station data](https://powietrze.gios.gov.pl/pjp/archives)

* Weather data for all three cities from 2011-2025: [Open-Meteo Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api)
  * Hourly 10m wind speed data 
  * Hourly relative humidity data
  * Daily 2m temperature data



## Authors & Contributors
Author: [Karolina Sienko](https://github.com/karolinasienko)

Contributors: Max Czapanskiy & Sloane Stephenson


## References

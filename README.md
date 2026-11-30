# PM2.5 Concentrations in Polish Cities

![Krakow Smog](images/poland_air_quality.jpg)
<p align="center">
  <a href="https://notesfrompoland.com/2021/01/12/krakow-records-third-worst-air-pollution-in-the-world-as-smog-descends-on-poland/">Krakow Smog</a>
</p>


## Purpose of this Repository
This repository is for the final project for EDS 222: Statistics for Environmental Data Science. The analysis uses statistical modeling to explore how temperature, wind speed, and relative humidity affect PM2.5 concentrations in different cities across Poland.

Read the blog post [here](https://karolinasienko.github.io/poland-air-quality/reports/blog-post.html).


## Package Dependencies

* `tidyverse`
* `ggplot2
* `lubridate`
* `janitor`
* `readxl`

## File Structure

```
poland-air-quality
├── _quarto.yml 
├── data
    ├── 2011_PM2.5_24g.xlsx
    ├── 2012_PM2.5_24g.xlsx
    ├── 2013_PM2.5_24g.xlsx
    ├── 2014_PM2.5_24g.xlsx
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
    ├── open-meteo-50.02N19.95E214m.csv
    ├── open-meteo-52.27N20.96E113m.csv
    └── open-meteo-54.38N18.67E10m.csv      
├── docs
    ├── reports
        ├── blog-post_files
        └── blog-post.html
    └── blog-post.qmd
├── images    
    └── poland_air_quality.jpg   
├── output     
├── R    
├── README.md   
└── reports
    └── blog-post.qmd
    └── references.bib
└── scratch.qmd
```


## Data Information & Access

* Daily PM2.5 levels in Krakow, Warsaw, and Gdansk from 2011-2025: [GIOS station data](https://powietrze.gios.gov.pl/pjp/archives)

* Weather data for all three cities from 2011-2025: [Open-Meteo Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api)
  * Hourly 10m wind speed data 
  * Hourly relative humidity data
  * Daily 2m temperature data



## Authors
Author: [Karolina Sienko](https://github.com/karolinasienko)

Contributors: 


## Citations

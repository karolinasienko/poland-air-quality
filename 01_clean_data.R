library(tidyverse)

source("R/util.R")

# Load PM2.5 data
filenames = c("data/2011_PM2.5_24g.xlsx",
              "data/2012_PM2.5_24g.xlsx",
              "data/2013_PM2.5_24g.xlsx",
              "data/2014_PM2.5_24g.xlsx",
              "data/2015_PM25_24g.xlsx",
              "data/2016_PM2.5_24g.xlsx",
              "data/2017_PM25_24g.xlsx",
              "data/2018_PM25_24g.xlsx",
              "data/2019_PM25_24g.xlsx",
              "data/2020_PM25_24g.xlsx",
              "data/2021_PM25_24g.xlsx",
              "data/2022_PM25_24g.xlsx",
              "data/2023_PM25_24g.xlsx",
              "data/2024_PM25_24g.xlsx",
              "data/2025_PM25_24g.xlsx")

# Old and new names of same station (from GIOŚ metadata file)
krakow_stations <- c("MpKrakowWIOSBuja6119", "MpKrakBujaka", "MpKrakOsPias")
warsaw_stations <- c("MzWarszUrsynow", "MzWarWokalna")
gdansk_stations <- c("Pm.01w.02m", "PmGdaPowWiel")

# Daily tables
daily_krakow_pm <- read_city_daily(krakow_stations, filenames)
daily_warsaw_pm <- read_city_daily(warsaw_stations, filenames)
daily_gdansk_pm <- read_city_daily(gdansk_stations, filenames)


# --- Average PM2.5 to monthly

# Monthly tables
monthly_krakow_pm <- daily_to_monthly(daily_krakow_pm)
monthly_warsaw_pm <- daily_to_monthly(daily_warsaw_pm)
monthly_gdansk_pm <- daily_to_monthly(daily_gdansk_pm)

# One PM2.5 table with all cities
monthly_pm <- bind_rows(
  Krakow = monthly_krakow_pm,
  Warsaw = monthly_warsaw_pm,
  Gdansk = monthly_gdansk_pm,
  .id = "city"
)


# --- Weather

# Load wind speed and temperature data for each city
krakow_wind_temp <- "data/open-meteo-50.10N19.90E214m.csv"
warsaw_wind_temp <- "data/open-meteo-52.20N21.00E113m.csv"
gdansk_wind_temp <- "data/open-meteo-54.40N18.60E10m.csv"

# Reading in data for each city
krakow_hourly_wind <- read_wind_speed(krakow_wind_temp)
krakow_daily_temp <- read_temp(krakow_wind_temp)

warsaw_hourly_wind <- read_wind_speed(warsaw_wind_temp)
warsaw_daily_temp <- read_temp(warsaw_wind_temp)

gdansk_hourly_wind <- read_wind_speed(gdansk_wind_temp)
gdansk_daily_temp <- read_temp(gdansk_wind_temp)

# Average daily wind speed for each city
krakow_daily_wind <- hourly_to_daily_wind(krakow_hourly_wind)
warsaw_daily_wind <- hourly_to_daily_wind(warsaw_hourly_wind)
gdansk_daily_wind <- hourly_to_daily_wind(gdansk_hourly_wind)

# For Kraków - proportion of days below "calm" wind speed threshold
prop_calm_days <- sum(krakow_daily_wind$daily_wind_m_s < 2) / nrow(krakow_daily_wind)

# Percent monthly calm days for each city
krakow_monthly_calm <- monthly_calm_pct(krakow_daily_wind)
warsaw_monthly_calm <- monthly_calm_pct(warsaw_daily_wind)
gdansk_monthly_calm <- monthly_calm_pct(gdansk_daily_wind)


# Temperature

# Monthly average temperature in each city
krakow_monthly_temp <- daily_to_monthly_temp(krakow_daily_temp)
warsaw_monthly_temp <- daily_to_monthly_temp(warsaw_daily_temp)
gdansk_monthly_temp <- daily_to_monthly_temp(gdansk_daily_temp)


# Combining weather data

# Stacking all city wind dataframes into one
monthly_calm <- bind_rows(
  Krakow = krakow_monthly_calm,
  Warsaw = warsaw_monthly_calm,
  Gdansk = gdansk_monthly_calm,
  .id = "city"
)

# Stacking all city temperature dataframes into one
monthly_temp <- bind_rows(
  Krakow = krakow_monthly_temp,
  Warsaw = warsaw_monthly_temp,
  Gdansk = gdansk_monthly_temp,
  .id = "city"
)

# Joining PM2.5 dataframe with all weather dataframes 
monthly_all <- monthly_pm |>
  left_join(monthly_calm,     by = c("city", "year", "month")) |>
  left_join(monthly_temp,     by = c("city", "year", "month"))


# --- Analysis Variables

# Date of ban in Kraków
ban_date <- as.Date("2019-09-01")

# Add columns to make analysis easier
monthly_all <- monthly_all |>
  mutate(
    month_start = make_date(year, month, 1), # combine year and month to plot time easier
    time = interval(ban_date, month_start) %/% months(1), # months since the ban: Sept 2019 = 0
    post = as.integer(month_start >= ban_date),
    city = factor(city, levels = c("Krakow", "Warsaw", "Gdansk")),
    season = case_when(month %in% c(12, 1, 2) ~ "Winter",
                       month %in% 3:5         ~ "Spring",
                       month %in% 6:8         ~ "Summer",
                       month %in% 9:11        ~ "Fall"),
    season = factor(season, levels = c("Spring", "Summer", "Fall", "Winter")),
    month_name = factor(month.abb[month], levels = month.abb),   # Jan, Feb, etc. in calendar order
  )

# Save cleaned data
dir.create(here::here("output"), showWarnings = FALSE)
write_csv(monthly_all, here::here("output", "clean_monthly_data.csv"))

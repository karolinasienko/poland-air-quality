
# Function to read one year's GIOS file and returns daily PM2.5 for one station 
read_pm_year <- function(filename, station_codes) {
    # -- Find the row with the station codes (row 1 in 2011-2015, row 2 from 2016)
    # Read only the first column
    first_col <- read_excel(filename, 
                            range = cell_cols("A"), 
                            col_names = FALSE, 
                            # add this to remove warnings
                            .name_repair = "minimal")[[1]] 
    # Find the "Kod stacji" row
    header_row <- which(first_col == "Kod stacji")

    # Read from that row down (as text because of metadata rows)
    text_data <- read_excel(filename, skip = header_row - 1, col_types = "text")

    # Use the first station code in list that exists in this file
    station <- intersect(station_codes, names(text_data))[1]

    text_data |> 
        select(date = `Kod stacji`, pm25 = all_of(station)) |> # need all_of() because `station` is a variable holding the column name - tells select() to use the name stored in the variable instead of a column called station
        mutate(
            date = as.Date(as.numeric(date), origin = "1899-12-30"),
            pm25 = as.numeric(str_replace(pm25, ",", ".")), # replace comma decimals in 2016-2018
            station_code = station
        ) |> 
        filter(!is.na(date)) # remove metadata rows
}


# Function to read each yearly file and stack all years into one daily table for one city
read_city_daily <- function(station_codes, filenames) {
    # Empty list to hold one table per file
    results <- list()
    
    for (file in filenames) {
        results[[file]] <- read_pm_year(file, station_codes = station_codes)
    }
    # Stacking tables
    bind_rows(results)
}


# Function to average a city's daily PM2.5 to monthly
daily_to_monthly <- function(daily_pm) {
    daily_pm |> 
        mutate(year = year(date), month = month(date)) |> 
        group_by(year, month) |> 
        summarize(pm25 = mean(pm25, na.rm = TRUE),
                  .groups = "drop")
}

# Function to read wind speed data for a city
read_wind_speed <- function(filename) {
    # Read csv as plain text because file contains two stacked tables plus metadata
    lines <- read_lines(filename)

    # Find the start of each table
    header <- which(str_starts(lines, "time"))

    # Hourly wind speed
    hourly_wind_speed <- read_csv(I(lines[header[1]:(header[2]-2)])) |> 
        clean_names() |> 
        select(time, wind_speed_10m_m_s)

    hourly_wind_speed
}

# Function to read temperature data for a city
read_temp <- function(filename) {
    # Read csv as plain text because file contains two stacked tables plus metadata
    lines <- read_lines(filename)

    # Find the start of each table
    header <- which(str_starts(lines, "time"))

    # Daily average temperature dataframe
    daily_avg_temp <- read_csv(I(lines[header[2]:length(lines)])) |>
        clean_names()

    daily_avg_temp
}

# Function for average daily wind speed for each city
hourly_to_daily_wind <- function(hourly_wind_speed) {
    hourly_wind_speed |>
        mutate(date = ymd(as.Date(time))) |> # Selecting date
        group_by(date) |> 
        summarize(daily_wind_m_s = mean(wind_speed_10m_m_s, na.rm = TRUE))
}

# Function for percent of calm days in each month
monthly_calm_pct <- function(daily_wind_speed) {
    monthly_calm <- daily_wind_speed |> 
        # Add T/F column for below threshold
        mutate(is_calm = (daily_wind_m_s < 2)) |> 

        mutate(year = year(date), month = month(date)) |> 
        group_by(year, month) |> 
        summarize(prop_calm_days = sum(is_calm)/n(), # calm days per number of days in each month
                  .groups = "drop")
    monthly_calm
}

# Function for average monthly temperature for each city
daily_to_monthly_temp <- function(daily_avg_temp) {
    monthly_temp <- daily_avg_temp |> 
    mutate(year = year(time), month = month(time)) |> 
    group_by(year, month) |> 
    summarize(monthly_avg_temp = mean(temperature_2m_mean_c, na.rm = TRUE))
    
    monthly_temp
}

# Function for a prediction grid for a city
pred_grid <- function(city) {
  expand_grid(
  time = seq(min(city$time), max(city$time), length.out = 101),
  post = 0:1,
  prop_calm_days = mean(city$prop_calm_days, na.rm=TRUE),
  monthly_avg_temp = mean(city$monthly_avg_temp, na.rm=TRUE),
  season = "Fall"
) |> 
  filter((time < 0 & post == 0) | (time >= 0 & post == 1))
}

# Function for creating an ITS results dataframe for a city
its_row <- function(city, glm){

  # time:post from summary table
  time_post_summ <- summary(glm)$coefficients["time:post", ]

  # CI for time:post
  ci <- confint(glm, "time:post")

  # Log-scale coefficient
  estimate <- time_post_summ["Estimate"]
     
  # p-value    
  p_value <- time_post_summ["Pr(>|t|)"]

  # Function for converting log scale to percent per year
  pct_year <- function(x) round((exp(12 * x) - 1) * 100, 1)

  # Create dataframe of results for a city
  data.frame(
    city = city,
    estimate = round(estimate, 4),
    change = pct_year(estimate),
    ci = paste(pct_year(ci[1]), "to", pct_year(ci)[2]),
    p_value = format.pval(p_value, digits = 3, eps = 0.001),
    row.names = NULL
  )
}
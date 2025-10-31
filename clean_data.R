library(dplyr)
library(tidyr)

load("world_bank_data.RData")

clean_indicator_data <- function(df) {
  df %>%
    filter(!is.na(value)) %>%
    filter(!grepl("income|aggregate|world|region|countries|area|Union|dividend", 
                  tolower(country.value), 
                  ignore.case = TRUE)) %>%
    filter(country.value != "") %>%
    mutate(year = as.numeric(date)) %>%
    select(country = country.value, iso3code = countryiso3code, year, value) %>%
    distinct(country, year, .keep_all = TRUE) %>%
    arrange(country, year)
}

gdp_clean <- clean_indicator_data(gdp_data) %>%
  rename(gdp_per_capita = value)

life_exp_clean <- clean_indicator_data(life_exp_data) %>%
  rename(life_expectancy = value)

pop_clean <- clean_indicator_data(pop_data) %>%
  rename(population = value)

master_df <- gdp_clean %>%
  full_join(life_exp_clean, by = c("country", "iso3code", "year")) %>%
  full_join(pop_clean, by = c("country", "iso3code", "year")) %>%
  filter(year >= 1970 & year <= 2022) %>%
  select(country, iso3code, year, gdp_per_capita, life_expectancy, population)

save(master_df, file = "master_data_clean.RData")
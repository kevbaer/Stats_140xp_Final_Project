library(tidyverse)
library(readxl)
library(janitor)

somalia <- read_excel(
  "raw_data/us-strikes-in-somalia-2007-to-present.xlsx",
  sheet = "All US actions"
) |>
  clean_names() |>
  rename(ID = x1) |>
  select(-c(strike_link, x19)) |>
  mutate(date = as_date(date)) |>
  mutate(country = "Somalia", .before = 1)

pakistan <- read_excel(
  "raw_data/cia-and-us-military-drone-strikes-in-pakistan-2004-to-present.xlsx",
  sheet = "Drone strikes data"
) |>
  clean_names() |>
  mutate(index = as.numeric(index)) |>
  mutate(ID = str_glue("PAK{str_pad(index, 3, pad = '0')}"), .before = 1) |>
  mutate(country = "Pakistan", .before = 1) |>
  rename_with(~ str_remove(.x, "_reported")) |>
  rename(
    president_number = strike_id,
    minimum_people_injured = minimum_injured,
    maximum_people_injured = maximum_injured,
    minimum_people_killed = minimum_total_people_killed,
    maximum_people_killed = maximum_total_people_killed,
  ) |>
  mutate(date = as_date(date)) |>
  select(-c(strike_link, x14, index))

yemen <- read_excel(
  "raw_data/us-strikes-in-yemen-2002-to-present.xlsx",
  sheet = "All US actions"
) |>
  clean_names() |>
  rename_with(~ str_remove(.x, "_reported")) |>
  rename(
    ID = strike_id,
    confirmed_possible_us_strike = confirmed_possible_us_attack,
    minimum_strikes = minimum_number_of_strikes,
    maximum_strikes = maximum_number_of_strikes,
    air_strike = air_operation,
    strike_type = type_of_attack
  ) |>
  select(-c(strike_link, x20))

all_strikes <- bind_rows(somalia, pakistan, yemen)

# ------------------------------------------------------------------
# 02_tidy.R
# Purpose: Turn the raw EARS-Net export into a tidy analysis table
# Input:   data-raw/ecdc_atlas_amr_accessed-2026-11-19.csv
# Output:  data/ears_tidy.csv
# Author:  Maeve Kathryn Geiger
# Created: 2026-12-02
# ------------------------------------------------------------------

library(tidyverse)

# Read raw data (same settings as 01_import.R) ---------------------
ears_raw <- read_csv(
  "data-raw/ecdc_atlas_amr_accessed-2026-11-19.csv",
  na = c("", "NA", "-")
)

# Split "Population" into pathogen and antibiotic, clean names -----
ears <- ears_raw |>
  separate_wider_delim(
    Population,
    delim = "|",
    names = c("pathogen", "antibiotic")
  ) |>
  janitor::clean_names()

# Keep only the measures needed for the analysis --------------------
# - "Data quality" rows (completeness of age/sex) are set aside for now
# - Keep counts of resistant and tested isolates, plus ECDC's own %
ears_core <- ears |>
  filter(
    antibiotic != "Data quality",
    indicator %in% c(
      "Total tested isolates",
      "R - resistant isolates",
      "R - resistant isolates, percentage"
    )
  ) |>
  select(pathogen, antibiotic, indicator, time,
         region_code, region_name, num_value)

glimpse(ears_core)
count(ears_core, indicator)
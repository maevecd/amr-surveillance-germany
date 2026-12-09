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

# Reshape: one row per pathogen × antibiotic × country × year -------
# Each indicator becomes its own column
ears_wide <- ears_core |>
  pivot_wider(
    names_from  = indicator,
    values_from = num_value
  ) |>
  rename(
    n_tested           = `Total tested isolates`,
    n_resistant        = `R - resistant isolates`,
    pct_resistant_ecdc = `R - resistant isolates, percentage`
  )

# Compute own % resistant ------------------------------------------
# ECDC's % is missing for 1,718 combinations; compute it from counts
ears_wide <- ears_wide |>
  mutate(pct_resistant = n_resistant / n_tested * 100)

# Check: own % vs ECDC's % (where ECDC gives one) --------------------
ears_wide |>
  filter(!is.na(pct_resistant_ecdc)) |>
  mutate(diff = pct_resistant - pct_resistant_ecdc) |>
  summarise(
    n_compared   = n(),
    max_abs_diff = max(abs(diff))
  )
# Result (2026-12-09): own % matches ECDC % for all 16,961 rows where
# ECDC gives one (max diff ~1e-8, rounding). Use pct_resistant.
# Note: 554 rows have n_tested < 10 -> % unstable; 57 rows at 100%
# (up to 211 tested). Set a minimum n_tested in the analysis.

# Save tidy table ----------------------------------------------------
ears_tidy <- ears_wide |>
  select(pathogen, antibiotic, region_code, region_name, time,
         n_tested, n_resistant, pct_resistant)

glimpse(ears_tidy)   # final check: 18,679 rows, 8 columns
write_csv(ears_tidy, "data/ears_tidy.csv")
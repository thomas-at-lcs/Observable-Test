library(dplyr)
library(tidyr)
library(jsonlite)

# # Clean and transform your data completely in R
# clean_penguins <- penguins |> 
#   filter(!is.na(flipper_len))

# # Export directly to JSON inside your Quarto directory
# write_json(clean_penguins, "data/penguins.json", auto_unbox = TRUE)

library(googlesheets4)

url = "https://docs.google.com/spreadsheets/d/1EG5iz5e3v7KsvYxC3AsAX1z7Z8OcQZeZ7xu4bvnmhAY/edit?gid=0#gid=0"
bd = read_sheet(url, sheet = 1) |>
  filter(!is.na(field_name))

# main data
get_raw_data <- function(raw_sheet) {
  raw_sheet |> 
    pivot_longer(
      cols = matches("^\\d{2}-\\d{2}$"),
      names_to = "year",
      values_to = "value"
    )
}

write_json(get_raw_data(bd), "data/budget.json", auto_unbox = TRUE)
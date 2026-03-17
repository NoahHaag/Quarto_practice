library(quarto)
library(purrr)

cities <- c("New York", "London", "Tokyo")

# Generate a custom file name for each report
output_names <- paste0("Report_", cities, ".html")

# Using purrr to map the automated rendering
walk2(cities, output_names, ~quarto_render(
  input = "Lesson_09.Rmd",
  output_file = .x,
  execute_params = list(city_name = .y)
))


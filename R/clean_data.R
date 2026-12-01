clean_data <- function(in_file = "Central Building Conversion Sequence Fall 26'.xlsx - Sheet1.csv",
                       year = 2026) {
  raw <- read_csv(in_file, col_types = "c", show_col_types = FALSE)
  names(raw) <- c("code", "building", "system", "duration", "spaces",
                  "plans_received", "plans_distributed",
                  "enab_start", "enab_end", "enab_comments",
                  "final_start", "final_end", "final_comments")

  df <- raw |>
    mutate(across(everything(), str_squish),
           across(!matches("start|end"),
                  ~ replace(.x, str_to_lower(.x) %in% c("", "-", "n/a", "unknown"), NA))) |>
    mutate(
      building = building |>
        str_replace("^Unknown\\((.+?)\\??\\)$", "\\1") |>
        str_replace_all("\\\\", "/") |>
        str_remove("\\s*\\(.+\\)") |>
        str_remove("\\s-\\s.+$") |>
        str_remove("\\s+Enabling Work$"),
      code   = str_remove(code, "\\*"),
      system = str_replace(system, "Electical", "Electrical")
    ) |>
    fill(building, .direction = "down") |>
    group_by(building) |>
    fill(code:plans_distributed, .direction = "downup") |>
    ungroup()

  to_date <- function(x) {
    d <- suppressWarnings(case_when(
      str_detect(x, "^\\d{1,2}-[A-Za-z]+$|^[A-Za-z]+-\\d{2}$") ~ dmy(paste0(x, "-", year)),
      TRUE ~ as.Date(NA)))
    list(date = d, text = if_else(is.na(d) & !is.na(x) & x != "-", x, NA))
  }
}

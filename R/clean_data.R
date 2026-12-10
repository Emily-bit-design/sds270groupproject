#' @title clean_data(): Clean and import the original geothermal dataset
#' @description
#' A short description...
#' 
#' Clean and reshape a building conversion schedule
#'
#' Reads the geothermal building conversion schedule file, standardizes text
#' and building names, and fills missing building information. Reshapes
#' enabling and final connection work into separate rows, attempts to convert
#' schedule dates, and retains unparsed date text as notes. Removes rows with
#' no phase information.
#'
#' As a side effect, writes `schedule_clean.csv` to the working directory and
#' prints the cleaned data.
#' @importFrom dplyr mutate across everything matches group_by ungroup
#'   select filter bind_rows if_all coalesce case_when if_else
#' @importFrom stringr str_squish str_to_lower str_replace str_replace_all
#'   str_remove str_detect
#' @importFrom lubridate dmy
#' @importFrom readr read_csv write_csv
#' @importFrom tidyr fill
#' @param in_file Path to the building conversion schedule CSV file.
#' @param year Integer. Default year used when parsing dates that omit a year.
#'
#' @return A tibble containing the cleaned schedule, returned invisibly.
#'
#' @examples
#' \dontrun{
#' clean_data("my_schedule.csv", year = 2026)
#' }
#'
#' @export
clean_data <- function(
    in_file = system.file(
      "extdata", "data_raw",
      "central_building_conversion_sequence_fall26.csv",
      package = "smithgeoth"
    ),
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

  phase <- function(p, s, e, cmt) {
    st <- to_date(df[[s]]); en <- to_date(df[[e]])
    df |>
      select(code:plans_distributed) |>
      mutate(phase = p, start = st$date, end = en$date,
             date_note = coalesce(st$text, en$text), comment = df[[cmt]])
  }

  clean <- bind_rows(
    phase("Enabling","enab_start",  "enab_end",  "enab_comments"),
    phase("Final Connection", "final_start", "final_end", "final_comments")
  ) |>
    filter(!if_all(c(start, end, date_note, comment), is.na))

  write_csv(clean, "schedule_clean.csv", na = "")
  print(clean, n = Inf)
}



clean_data <- function(df, vars) {
  df <- df |>
    rename(`Construction Duration` = `Construction\r\nDuration`)
  rows <- nrow(df)
  for (j in seq_along(vars)) {
    var <- vars[[j]]
    for (i in 1:rows) {
        if (is.na(df[i, var])) {
          print(df[i, var])
         x <- i-1
         df[i, var] <- df[x, var]
         print(df[i, var])
    }
  }
  }
}


vars <- c("Code", "Building", "New System", "Construction Duration", "Building Spaces", "Logistics Plans Received", "Logistics Plans Distributed")

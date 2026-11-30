clean_data <- function(df, vars) {
  for (j in seq_along(vars)) {
    var <- vars[[j]]
    for (i in seq_along(df$var)) {
      if (is.na(df$var[i]) == TRUE) {
        df$var[i] <- df$var[i-1]
    }
  }
}
}

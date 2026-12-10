#' @title pie_chart(): Pie chart of a categorical column
#' @description
#' Draws a pie chart of category counts for a column in the cleaned
#' geothermal schedule.
#'
#' @importFrom ggplot2 ggplot aes geom_bar coord_polar theme_void
#' @importFrom rlang .data
#'
#' @param data A data frame, typically from [clean_data()].
#' @param x Character string naming the categorical column to plot.
#' @param ... Additional arguments passed to [ggplot2::geom_bar()].
#'
#' @return A `ggplot` object.
#'
#' @examples
#' \dontrun{
#' geothermal <- clean_data()
#' pie(geothermal, "building")
#' }
#'
#' @export
pie_chart <- function(data, x, ...) {
  ggplot2::ggplot(
    data = data,
    mapping = ggplot2::aes(x = "", y = .data[[x]], fill = .data[[x]])
  ) +
    ggplot2::geom_bar(stat = "identity", width = 1, ...) +
    ggplot2::coord_polar(theta = "y") +
    ggplot2::theme_void()
}
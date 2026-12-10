#' @title bar(): Plot bar graph for Smith geothermal data
#' @description
#' Draws a bar chart of counts for a categorical column in the cleaned
#' geothermal schedule, flipping coordinates for readability.
#'
#' @importFrom ggplot2 aes geom_bar theme_minimal coord_flip labs
#' @importFrom rlang .data
#'
#' @param data A data frame (e.g. output of [clean_data()]).
#' @param x Character string naming the column to plot on the x-axis.
#' @param title Optional character. Plot title. `NULL` (default) omits it.
#' @param xlab Optional character. x-axis label. `NULL` (default) omits it.
#' @param ylab Optional character. y-axis label. `NULL` (default) omits it.
#' @param ... Additional arguments passed to [ggplot2::geom_bar()].
#'
#' @return A `ggplot` object.
#' @export
bar <- function(data, x, title = NULL, xlab = NULL, ylab = NULL, ...) {
  ggplot2::ggplot(data, ggplot2::aes(x = .data[[x]])) +
    ggplot2::geom_bar(...) +
    ggplot2::labs(title = title, x = xlab, y = ylab) +
    ggplot2::theme_minimal() +
    ggplot2::coord_flip()
}
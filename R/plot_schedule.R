#' Plot scheduled duration by start date
#'
#'A scatter plot of scheduled start dates and durations,
#' with a linear trend line for the two construction phase.
#' 
#' @param data A data frame with start, end, and phase columns.
#' @return A ggplot graph
#' @examples
#' plot_schedule_scatter(schedule_clean)
#' @export
plot_schedule_scatter <- function(data) {
  
  data$start <- as.Date(data$start)
  data$end <- as.Date(data$end)
  data$scheduled_days <- as.numeric(data$end - data$start)
  
  data <- data[
    !is.na(data$start) &
      !is.na(data$scheduled_days) &
      data$scheduled_days >= 0 &
      !is.na(data$phase) &
      data$phase != "",
  ]
  ggplot2::ggplot(
    data,
    ggplot2::aes(
      x = .data$start,
      y = .data$scheduled_days,
      color = .data$phase
    )
  ) +
    ggplot2::geom_point(
      size = 3,
      alpha = 0.7
    ) +
    ggplot2::geom_smooth(
      method = "lm",
      formula = y ~ x,
      se = FALSE
    ) +
    ggplot2::labs(
      title = "When does construction begin?",
      subtitle = "Scheduled duration by construction phase",
      x = "Scheduled start date",
      y = "Scheduled duration (calendar days)",
      color = "Construction phase",
      caption = "Each point represents one schedule record."
    ) +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      legend.position = "top"
    )
}

#' Compare scheduled duration between two construction phases
#' 
#' Creates box plots comparing scheduled duration between Enabling
#' and Final Connection. Jittered points show individual schedule
#' records.
#' @param data A data frame with start, end, and phase columns.
#' @return A ggplot graph
#' @examples
#' plot_schedule_box(schedule_clean)
#' @importFrom rlang .data
#' @export
plot_schedule_box <- function(data) {
  
  data$start <- as.Date(data$start)
  data$end <- as.Date(data$end)
  data$scheduled_days <- as.numeric(data$end - data$start)
  
  data <- data[
    !is.na(data$start) &
      !is.na(data$scheduled_days) &
      data$scheduled_days >= 0 &
      !is.na(data$phase) &
      data$phase != "",
  ]
  
  ggplot2::ggplot(
    data,
    ggplot2::aes(
      x = .data$phase,
      y = .data$scheduled_days,
      fill = .data$phase
    )
  ) +
    ggplot2::geom_boxplot(
      width = 0.4,
      alpha = 0.5,
      outlier.shape = NA
    ) +
    ggplot2::geom_jitter(
      ggplot2::aes(color = .data$phase),
      width = 0.12,
      height = 0,
      size = 2,
      alpha = 0.6
    ) +
    ggplot2::labs(
      title = "How does scheduled duration vary by phase?",
      subtitle = "Distribution of scheduled duration with individual records",
      x = "Construction phase",
      y = "Scheduled duration (calendar days)",
      caption = "Each point represents one schedule record."
    ) +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      legend.position = "none"
    )
}

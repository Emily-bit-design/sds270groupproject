test_that("schedule plots calculate durations and removes na values and missing dates", {
  test_data<- data.frame(
    start = c("2026-05-01", "2026-06-01", NA),
    end = c("2026-05-05", "2026-06-11", "2026-06-15"),
    phase = c("Enabling", "Final Connection", "Enabling")
  )
  
  scatter <- plot_schedule_scatter(test_data)
  box <- plot_schedule_box(test_data)
  
  expect_s3_class(scatter, "ggplot")
  expect_s3_class(box, "ggplot")
  
  expect_equal(scatter$data$scheduled_days, c(4, 10))
  expect_equal(box$data$scheduled_days, c(4, 10))
  
  expect_snapshot({
    print(scatter$data[, c("phase", "scheduled_days")])
    print(box$data[, c("phase", "scheduled_days")])
  })
})

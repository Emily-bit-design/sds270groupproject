test_that("non-date becomes date", {
  expect_identical(geothermal_map(), geothermal_map(end_date = "2026-09-03"))
})
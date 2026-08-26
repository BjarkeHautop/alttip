test_that("Counter counts", {
  counter <- Counter$new()
  expect_equal(counter$value(), 0)
  counter$increment()
  counter$increment(by = 2)
  expect_equal(counter$value(), 3)
})

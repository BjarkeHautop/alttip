test_that("greet() greets", {
  expect_equal(greet("world"), "Hello, world!")
  expect_equal(greet("world", loud = TRUE), "HELLO, WORLD!")
})

test_that("add() adds", {
  expect_equal(add(1, 2), 3)
})

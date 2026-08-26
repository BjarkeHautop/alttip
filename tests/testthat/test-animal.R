test_that("animal() and its methods work", {
  rex <- animal("Rex", "woof")
  expect_s3_class(rex, "animal")
  expect_output(speak.animal(rex), "Rex says woof!")
  expect_output(speak(rex), "Rex says woof!")
  expect_output(print(rex), "<animal: Rex>")
})

#' A simple counter
#'
#' An `R6` class, kept deliberately small. Exists to show another case
#' reftip can't resolve: a call through `$`, like `counter$increment()`,
#' since nothing in the source says which class's methods to look up (see
#' reftip's known limitations).
#'
#' @export
#'
#' @importFrom R6 R6Class
#'
#' @examples
#' counter <- Counter$new()
#' counter$increment()
#' counter$increment(by = 2)
#' counter$value()
Counter <- R6::R6Class( # nolint: object_name_linter.
  "Counter",
  public = list(
    #' @description Create a new counter.
    #' @param start Numeric. The starting value.
    initialize = function(start = 0) {
      private$count <- start
    },
    #' @description Increment the counter.
    #' @param by Numeric. The amount to increment by.
    increment = function(by = 1) {
      private$count <- private$count + by
      invisible(self)
    },
    #' @description Read the current value.
    value = function() {
      private$count
    }
  ),
  private = list(
    count = 0
  )
)

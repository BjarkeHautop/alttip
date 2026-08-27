#' A simple counter
#'
#' An `R6` class, kept deliberately small.
#' Only first sentence shown on preview.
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
Counter <- R6::R6Class(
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

#' An animal
#'
#' A minimal S3 class for showvcase. Only first sentence shown on preview.
#'
#' @param name Character. The animal's name.
#' @param sound Character. The sound it makes.
#'
#' @return An object of class `animal`.
#' @export
#'
#' @examples
#' rex <- animal("Rex", "woof")
#' speak.animal(rex)
animal <- function(name, sound) {
  structure(list(name = name, sound = sound), class = "animal")
}

#' @rdname animal
#' @param x An `animal` object.
#' @param ... Unused.
#' @export
#' @rawNamespace export(print.animal)
print.animal <- function(x, ...) {
  cat(sprintf("<animal: %s>\n", x$name))
  invisible(x)
}

#' Make something speak
#'
#' A generic with a single `animal` method. Only first sentence shown on preview.
#'
#' @param x An object to make speak.
#' @param ... Passed to methods.
#'
#' @return Invisibly, `x`.
#' @export
speak <- function(x, ...) {
  UseMethod("speak")
}

#' @rdname speak
#' @export
#' @rawNamespace export(speak.animal)
speak.animal <- function(x, ...) {
  cat(sprintf("%s says %s!\n", x$name, x$sound))
  invisible(x)
}

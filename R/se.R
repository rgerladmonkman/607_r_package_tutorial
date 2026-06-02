#' Calculate standard error of the mean
#'
#' @param x A numeric vector.
#'
#' @return A single numeric value representing the standard error.
#' @export
#'
#' @examples
#' se(c(1, 2, 3, 4, 5))
se <- function(x) {
  sd(x, na.rm = TRUE) / sqrt(sum(!is.na(x)))
}

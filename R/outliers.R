#' Find outliers in a numeric vector
#'
#' @param x A numeric vector.
#' @param threshold Numeric. Number of SDs from the mean to flag as an outlier. Default is 3.
#'
#' @return A numeric vector of outlier values.
#' @export
#'
#' @examples
#' outliers(c(1, 2, 3, 4, 5, 100))
#' outliers(c(1, 2, 3, 4, 5, 100), threshold = 2)
outliers <- function(x, threshold = 3) {
  z <- z_score(x)
  x[abs(z) > threshold]
}

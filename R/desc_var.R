#' Describe a numeric variable
#'
#' @param x A numeric vector.
#'
#' @return A data frame with n, mean, sd, min, and max.
#' @export
#'
#' @examples
#' describe_var(c(1, 2, 3, 4, 5, NA))
desc_var <- function(x) {
  data.frame(
    n    = sum(!is.na(x)),
    mean = mean(x, na.rm = TRUE),
    sd   = sd(x, na.rm = TRUE),
    min  = min(x, na.rm = TRUE),
    max  = max(x, na.rm = TRUE)
  )
}

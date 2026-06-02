#' Create a frequency table
#'
#' @param x A vector of categorical values.
#'
#' @return A data frame with value, count, and percent columns.
#' @export
#'
#' @examples
#' freq_table(c("agree", "disagree", "agree", "neutral", "agree"))
freq_table <- function(x) {
  counts <- table(x)
  data.frame(
    value   = names(counts),
    count   = as.integer(counts),
    percent = round(as.integer(counts) / sum(counts) * 100, 1)
  )
}

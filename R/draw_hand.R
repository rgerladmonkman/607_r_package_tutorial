#' Draw a hand of cards from a deck
#'
#' @param n Numeric. Number of cards to draw. Default is 5.
#' @param deck A character vector of card names to draw from.
#'
#' @return Prints the drawn cards to the console.
#' @export
#'
#' @examples
#' draw_hand(5, deck = c("Kuriboh", "Mirror Force", "Raigeki", "Dark Hole", "Sangan"))
draw_hand <- function(n = 5, deck) {
  if (missing(deck)) {
    stop("You need to provide a deck! Try: draw_hand(5, deck = yugioh_monsters$name)")
  }
  if (n > length(deck)) {
    stop(paste0("You can't draw ", n, " cards from a deck of only ", length(deck), "!"))
  }
  cat("You drew:\n")
  cat(paste0("- ", sample(deck, n, replace = FALSE)), sep = "\n")
}

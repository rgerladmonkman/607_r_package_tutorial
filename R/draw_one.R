#' Draw one card from the remaining deck
#'
#' @param hand A character vector of cards currently in your hand.
#' @param deck A character vector of all card names in the deck.
#'
#' @return A character vector of your updated hand with the new card added.
#' @export
#'
#' @examples
#' draw1(c("Kuriboh", "Mirror Force"), deck = c("Kuriboh", "Mirror Force", "Raigeki", "Dark Hole", "Sangan"))
draw_one <- function(hand, deck) {
  if (missing(hand)) {
    stop("You need to provide your current hand!")
  }
  if (missing(deck)) {
    stop("You need to provide a deck! Try: draw1(hand, deck = yugioh_monsters$name)")
  }

  remaining <- deck[!deck %in% hand]

  if (length(remaining) == 0) {
    stop("No cards left in the deck!")
  }

  new_card <- sample(remaining, 1)
  cat("You drew:", new_card, "\n")
  invisible(c(hand, new_card))
}

#' Check if you have assembled Exodia
#'
#' @param hand A character vector of cards in your hand.
#'
#' @return Prints whether Exodia is complete and lists any missing pieces.
#' @export
#'
#' @examples
#' is_exodia(c("Exodia the Forbidden One", "Left Arm of the Forbidden One",
#'             "Right Arm of the Forbidden One", "Left Leg of the Forbidden One",
#'             "Right Leg of the Forbidden One"))
is_exodia <- function(hand) {
  exodia_pieces <- c(
    "Exodia the Forbidden One",
    "Left Arm of the Forbidden One",
    "Right Arm of the Forbidden One",
    "Left Leg of the Forbidden One",
    "Right Leg of the Forbidden One"
  )

  if (all(exodia_pieces %in% hand)) {
    cat("YOU HAVE ASSEMBLED EXODIA!\n")
    cat("OBLITERATE!!! You win the duel!\n")
    invisible(TRUE)
  } else {
    missing_pieces <- exodia_pieces[!exodia_pieces %in% hand]
    cat("You don't have Exodia yet. Still missing:\n")
    cat(paste0("- ", missing_pieces), sep = "\n")
    invisible(FALSE)
  }
}

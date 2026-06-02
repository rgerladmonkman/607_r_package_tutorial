#' Calculate remaining life points after taking damage
#'
#' @param current Numeric. Current life points. Default is 8000.
#' @param damage Numeric. Amount of damage taken.
#'
#' @return Prints remaining life points to the console.
#' @export
#'
#' @examples
#' life_points(8000, 2500)
#' life_points(1000, 2500)
life_points <- function(current = 8000, damage) {
  if (missing(damage)) {
    stop("You need to provide a damage amount!")
  }

  remaining <- current - damage

  if (remaining <= 0) {
    cat("Your life points have dropped to 0!\n")
    cat("GAME OVER! You lose the duel!\n")
    invisible(0)
  } else {
    cat("You took", damage, "damage!\n")
    cat("Remaining life points:", remaining, "\n")
    invisible(remaining)
  }
}

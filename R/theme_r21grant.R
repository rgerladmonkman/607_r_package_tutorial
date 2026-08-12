#' Grant figure theme
#'
#' Consistent ggplot2 theme for grant figures - Arial 18pt base size,
#' no gridlines, minimal black axis lines.
#'
#' @format A \code{\link[ggplot2]{theme}} object.
#' @export
theme_r21grant <- ggplot2::theme_minimal(base_size = 18, base_family = "Arial") +
  ggplot2::theme(
    text = ggplot2::element_text(family = "Arial"),
    plot.title = ggplot2::element_text(hjust = 0.5, face = "plain", size = 18),
    axis.title = ggplot2::element_text(size = 16),
    axis.text = ggplot2::element_text(size = 14, color = "black"),
    axis.line = ggplot2::element_line(color = "black", linewidth = 0.3),
    axis.ticks = ggplot2::element_line(color = "black", linewidth = 0.3),
    panel.grid = ggplot2::element_blank(),
    panel.border = ggplot2::element_blank(),
    legend.position = "right",
    legend.text = ggplot2::element_text(size = 14),
    legend.title = ggplot2::element_text(size = 16),
    strip.text = ggplot2::element_text(size = 18, face = "plain"),
    plot.margin = ggplot2::margin(t = 8, r = 8, b = 6, l = 6)
  )

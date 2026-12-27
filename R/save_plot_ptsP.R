#' Save plot to files in .png (p), .tif (t), .svg (s), and .pdf (P) formats
#'
#' @param plot Plot to save.
#' @param filename_without_ext File name to create on disc without file extension (e.g., .png, .tif).
#' @param width Dimensions (defaults to "mm") of the graphic device to save the plot. Defaults to NA. In case of NA, the dimensions are inferred from the incoming plot object (see ?tidyplots::save_plot()).
#' @param height Dimensions (defaults to "mm") of the graphic device to save the plot. Defaults to NA. In case of NA, the dimensions are inferred from the incoming plot object (see ?tidyplots::save_plot()).
#' @param dpi Dots per inch (defaults to 300).
#' @param ... Other arguments passed on to the graphics device function, as specified by device.
#'
#' @returns Saved `tidyplot` figures.
#'
#' @export
#' @examples
#' library(tidyplots)
#'
#' p1 <- tidyplots::study |>
#'   tidyplot(x = treatment, y = score) |>
#'   add_data_points_beeswarm() |>
#'   add_title(title = "p1")
#'
#' path_tempdir <- withr::local_tempdir()
#' fs::dir_create(path_tempdir)
#' 
#' p1 |>
#'   save_plot_ptsP(filename_without_ext = file.path(path_tempdir, "p1"))
#'
#' p2 <- p1 |>
#'   tidyplots::adjust_title(title = "p2")
#'
#' # install.packages("patchwork")
#' patchwork::wrap_plots(p1, p2) |>
#'   save_plot_ptsP(
#'     filename_without_ext = file.path(path_tempdir, "p1_p2"), 
#'     width = 140 # tailored width
#'   )
save_plot_ptsP <- function(
  plot,
  filename_without_ext,
  width = NA,
  height = NA,
  dpi = 300,
  ...
) {
  if (
    fs::path_ext(filename_without_ext) %in%
      c(
        "png",
        "PNG",
        "tif",
        "TIF",
        "jpg",
        "JPG",
        "jpeg",
        "JPEG",
        "tiff",
        "TIFF",
        "svg",
        "SVG",
        "pdf",
        "PDF"
      )
  ) {
    stop(
      "`filename_without_ext` should not contain a file extension (e.g., .png, .tif)!"
    )
  }

  tidyplots::save_plot(
    plot = plot,
    filename = paste0(filename_without_ext, ".png"),
    width = width,
    height = height,
    dpi = dpi,
    view_plot = TRUE,
    ...
  )

  tidyplots::save_plot(
    plot = plot,
    filename = paste0(filename_without_ext, ".tif"),
    width = width,
    height = height,
    dpi = dpi,
    view_plot = FALSE,
    ...
  )

  tidyplots::save_plot(
    plot = plot,
    filename = paste0(filename_without_ext, ".svg"),
    width = width,
    height = height,
    view_plot = FALSE,
    ...
  )

  tidyplots::save_plot(
    plot = plot,
    filename = paste0(filename_without_ext, ".pdf"),
    width = width,
    height = height,
    view_plot = FALSE,
    ...
  )

  message("Yes, saved in .png, .tif, .svg, and .pdf formats.")
}

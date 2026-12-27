# Save plot to files in .png (p), .tif (t), .svg (s), and .pdf (P) formats

Save plot to files in .png (p), .tif (t), .svg (s), and .pdf (P) formats

## Usage

``` r
save_plot_ptsP(
  plot,
  filename_without_ext,
  width = NA,
  height = NA,
  dpi = 300,
  ...
)
```

## Arguments

- plot:

  Plot to save.

- filename_without_ext:

  File name to create on disc without file extension (e.g., .png, .tif).

- width:

  Dimensions (defaults to "mm") of the graphic device to save the plot.
  Defaults to NA. In case of NA, the dimensions are inferred from the
  incoming plot object (see ?tidyplots::save_plot()).

- height:

  Dimensions (defaults to "mm") of the graphic device to save the plot.
  Defaults to NA. In case of NA, the dimensions are inferred from the
  incoming plot object (see ?tidyplots::save_plot()).

- dpi:

  Dots per inch (defaults to 300).

- ...:

  Other arguments passed on to the graphics device function, as
  specified by device.

## Value

Saved `tidyplot` figures.

## Examples

``` r
library(tidyplots)

p1 <- tidyplots::study |>
  tidyplot(x = treatment, y = score) |>
  add_data_points_beeswarm() |>
  add_title(title = "p1")

path_tempdir <- withr::local_tempdir()
fs::dir_create(path_tempdir)

p1 |>
  save_plot_ptsP(filename_without_ext = file.path(path_tempdir, "p1"))
#> ✔ save_plot: saved to /tmp/RtmpK8oBz9/file1ab53b53b8f4/p1.png

#> ✔ save_plot: saved to /tmp/RtmpK8oBz9/file1ab53b53b8f4/p1.tif
#> ✔ save_plot: saved to /tmp/RtmpK8oBz9/file1ab53b53b8f4/p1.svg
#> ✔ save_plot: saved to /tmp/RtmpK8oBz9/file1ab53b53b8f4/p1.pdf
#> Yes, saved in .png, .tif, .svg, and .pdf formats.

p2 <- p1 |>
  tidyplots::adjust_title(title = "p2")

# install.packages("patchwork")
patchwork::wrap_plots(p1, p2) |>
  save_plot_ptsP(
    filename_without_ext = file.path(path_tempdir, "p1_p2"), 
    width = 140 # tailored width
  )
#> ✔ save_plot: saved to /tmp/RtmpK8oBz9/file1ab53b53b8f4/p1_p2.png

#> ✔ save_plot: saved to /tmp/RtmpK8oBz9/file1ab53b53b8f4/p1_p2.tif
#> ✔ save_plot: saved to /tmp/RtmpK8oBz9/file1ab53b53b8f4/p1_p2.svg
#> ✔ save_plot: saved to /tmp/RtmpK8oBz9/file1ab53b53b8f4/p1_p2.pdf
#> Yes, saved in .png, .tif, .svg, and .pdf formats.
```

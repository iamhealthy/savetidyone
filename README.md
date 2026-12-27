
<!-- README.md is generated from README.Rmd. Please edit that file -->

# savetidyone <a href="https://iamhealthy.github.io/savetidyone/"><img src="man/figures/logo.svg" align="right" height="139" alt="savetidyone website" /></a>

<!-- badges: start -->

[![R-CMD-check](https://github.com/iamhealthy/savetidyone/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/iamhealthy/savetidyone/actions/workflows/R-CMD-check.yaml)
[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
<!-- badges: end -->

The goal of savetidyone is to save tidyplot object (i.e., plot/figure)
in multiple figure formats efficiently.

## Installation

You can install the development version of savetidyone from
[Github](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("iamhealthy/savetidyone")
```

## Example

``` r
library(tidyplots)
#> tidyplots 0.4.0.9000
#> In publications, please cite: https://doi.org/10.1002/imt2.70018
library(savetidyone)

p1 <- study |> 
  tidyplot(x = treatment, y = score) |> 
  add_data_points_beeswarm() |> 
  add_title(title = "p1")

# For `save_plot_ptP()` (i.e., in .png, .tif, and .pdf formats)
path_tempdir_ptP <- withr::local_tempdir()
path_tempdir_ptP
#> [1] "C:\\Users\\kang_w\\AppData\\Local\\Temp\\RtmpcjdYFU\\file8adc7fe56fa9"
fs::dir_create(path_tempdir_ptP)

p1 |> 
  save_plot_ptP(
    filename_without_ext = file.path(path_tempdir_ptP, "p1")
  )
#> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc7fe56fa9/p1.png'
```

<img src="man/figures/README-ptP-1.png" alt="" width="100%" style="display: block; margin: auto;" />

    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc7fe56fa9/p1.tif'
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc7fe56fa9/p1.pdf'
    #> Yes, saved in .png, .tif, and .pdf formats.

    p2 <- p1 |> 
      adjust_title(title = "p2")

    patchwork::wrap_plots(p1, p2) |> 
      save_plot_ptP(
        filename_without_ext = file.path(path_tempdir_ptP, "p1_p2"),
        width = 140 # tailored width
      )
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc7fe56fa9/p1_p2.png'

<img src="man/figures/README-ptP-2.png" alt="" width="100%" style="display: block; margin: auto;" />

    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc7fe56fa9/p1_p2.tif'
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc7fe56fa9/p1_p2.pdf'
    #> Yes, saved in .png, .tif, and .pdf formats.

``` r
# For `save_plot_pts()` (i.e., in .png, .tif, and .svg formats)
path_tempdir_pts <- withr::local_tempdir()
path_tempdir_pts
#> [1] "C:\\Users\\kang_w\\AppData\\Local\\Temp\\RtmpcjdYFU\\file8adc49e13e8e"
fs::dir_create(path_tempdir_pts)

p1 |> 
  save_plot_ptP(
    filename_without_ext = file.path(path_tempdir_pts, "p1")
  )
#> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc49e13e8e/p1.png'
```

<img src="man/figures/README-pts-1.png" alt="" width="100%" style="display: block; margin: auto;" />

    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc49e13e8e/p1.tif'
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc49e13e8e/p1.pdf'
    #> Yes, saved in .png, .tif, and .pdf formats.

    p2 <- p1 |> 
      adjust_title(title = "p2")

    patchwork::wrap_plots(p1, p2) |> 
      save_plot_pts(
        filename_without_ext = file.path(path_tempdir_pts, "p1_p2"),
        width = 140 # tailored width
      )
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc49e13e8e/p1_p2.png'

<img src="man/figures/README-pts-2.png" alt="" width="100%" style="display: block; margin: auto;" />

    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc49e13e8e/p1_p2.tif'
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc49e13e8e/p1_p2.svg'
    #> Yes, saved in .png, .tif, and .svg formats.

``` r
# For `save_plot_ptsP()` (i.e., in .png, .tif, .svg, and .pdf formats)
path_tempdir_ptsP <- withr::local_tempdir()
path_tempdir_ptsP
#> [1] "C:\\Users\\kang_w\\AppData\\Local\\Temp\\RtmpcjdYFU\\file8adc438b2e43"
fs::dir_create(path_tempdir_ptsP)

p1 |> 
  save_plot_ptsP(
    filename_without_ext = file.path(path_tempdir_ptsP, "p1")
  )
#> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc438b2e43/p1.png'
```

<img src="man/figures/README-ptsP-1.png" alt="" width="100%" style="display: block; margin: auto;" />

    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc438b2e43/p1.tif'
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc438b2e43/p1.svg'
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc438b2e43/p1.pdf'
    #> Yes, saved in .png, .tif, .svg, and .pdf formats.

    p2 <- p1 |> 
      adjust_title(title = "p2")

    patchwork::wrap_plots(p1, p2) |> 
      save_plot_ptsP(
        filename_without_ext = file.path(path_tempdir_ptsP, "p1_p2"),
        width = 140 # tailored width
      )
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc438b2e43/p1_p2.png'

<img src="man/figures/README-ptsP-2.png" alt="" width="100%" style="display: block; margin: auto;" />

    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc438b2e43/p1_p2.tif'
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc438b2e43/p1_p2.svg'
    #> ✔ save_plot: saved to 'C:\Users\kang_w\AppData\Local\Temp\RtmpcjdYFU\file8adc438b2e43/p1_p2.pdf'
    #> Yes, saved in .png, .tif, .svg, and .pdf formats.

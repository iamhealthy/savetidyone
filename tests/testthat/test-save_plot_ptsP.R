test_that("save_plot_ptsP works", {
  path_tempdir <- withr::local_tempdir()
  fs::dir_create(path_tempdir)

  p1 <- tidyplots::study |>
    tidyplots::tidyplot(x = treatment, y = score) |>
    tidyplots::add_data_points_beeswarm() |>
    tidyplots::add_title(title = "p1")

  path_tempfile <- file.path(path_tempdir, "p1")
  p1 |>
    save_plot_ptsP(path_tempfile)

  tempfile_ls <- fs::dir_ls(path_tempdir, regexp = ".p1.") |>
    basename()

  expect_setequal(tempfile_ls, c("p1.png", "p1.tif", "p1.svg", "p1.pdf"))
})

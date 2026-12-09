# Run from the repository root: Rscript scripts/render_reports.R
# RStudio users can instead open the Rmd files and knit in order.
root <- normalizePath(getwd(), winslash = "/", mustWork = TRUE)
base <- file.path(root, "Canadian_Aviation_Flight_Level_Analysis_v2.Rmd")
advanced <- file.path(root, "Canadian_Aviation_Advanced_Analysis_v3_2.Rmd")
if (!all(file.exists(c(base, advanced)))) stop("Run from the repository root.")
if (!requireNamespace("rmarkdown", quietly = TRUE)) stop("Run scripts/install_packages.R first.")
if (!rmarkdown::pandoc_available()) stop("Pandoc is required; use RStudio or install Pandoc.")
expected <- paste0(rep(2024:2026, c(4,4,3)), "_Q", c(1:4,1:4,1:3))
files <- list.files(file.path(root, "raw"), pattern = "\\.parquet$", ignore.case = TRUE)
quarters <- regmatches(files, regexpr("202[4-6]_Q[1-4]", files))
if (!setequal(quarters, expected) || anyDuplicated(quarters)) stop("Supply one Parquet file per quarter from 2024 Q1 through 2026 Q3 (see raw/README.md).")
out <- file.path(root, "generated_reports")
dir.create(out, showWarnings = FALSE, recursive = TRUE)
rmarkdown::render(base, output_dir = out, knit_root_dir = root,
                  params = list(rebuild = TRUE, end_date = "2026-09-30"),
                  envir = new.env(parent = globalenv()))
rmarkdown::render(advanced, output_dir = out, knit_root_dir = root,
                  envir = new.env(parent = globalenv()))
message("Reports saved to generated_reports/; data and Excel outputs are in analysis_output/.")

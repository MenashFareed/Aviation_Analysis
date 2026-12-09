# Run from the repository root: Rscript scripts/install_packages.R
packages <- c("DBI", "duckdb", "ggplot2", "scales", "knitr", "rmarkdown", "writexl")
missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")
if (!rmarkdown::pandoc_available()) message("Pandoc is needed to render reports. Install Pandoc or use RStudio's bundled Pandoc.")

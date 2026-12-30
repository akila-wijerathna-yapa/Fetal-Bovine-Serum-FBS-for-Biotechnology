# Runs all four figure scripts in sequence.
# Set the R working directory to the "rplots" folder (containing data/ and scripts/) first,
# e.g. in Positron: Session > Set Working Directory > To Source File Location (from this file),
# then setwd("..") once, or just open the .Rproj / folder at the "rplots" root.

required_pkgs <- c("ggplot2", "readr", "tidyr", "dplyr")
missing_pkgs <- required_pkgs[!sapply(required_pkgs, requireNamespace, quietly = TRUE)]
if (length(missing_pkgs) > 0) install.packages(missing_pkgs)

source("scripts/fig1_protein_counts.R")
source("scripts/fig2_grade_proteins.R")
source("scripts/fig3_pufa_variability.R")
source("scripts/fig4_cv_hormones.R")

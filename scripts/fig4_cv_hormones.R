# Fig. 4 - CV% of most variable biochemical parameters in commercial FBS (Stival et al., 2025)
# Run in Positron: set working directory to the folder containing /data, then source this file.

library(ggplot2)
library(readr)
library(tidyr)
library(dplyr)

df <- read_csv("data/fig4_cv_hormones.csv", show_col_types = FALSE)
df$parameter <- factor(df$parameter, levels = df$parameter)  # preserve order

df_long <- df %>%
  pivot_longer(
    cols = c(cv_noninactivated_pct, cv_inactivated_pct),
    names_to = "condition",
    values_to = "cv_pct"
  ) %>%
  mutate(condition = recode(condition,
    cv_noninactivated_pct = "Non-inactivated FBS",
    cv_inactivated_pct    = "Heat-inactivated FBS"
  ))

p <- ggplot(df_long, aes(x = parameter, y = cv_pct, fill = condition)) +
  geom_col(position = position_dodge(width = 0.75), width = 0.65, color = "grey30", linewidth = 0.2,
           na.rm = TRUE) +
  scale_fill_manual(values = c("Non-inactivated FBS" = "#4472C4", "Heat-inactivated FBS" = "#ED7D31")) +
  labs(
    x = NULL,
    y = "Coefficient of variation (%)",
    fill = NULL
  ) +
  theme_minimal(base_size = 12) +
  theme(
    axis.text.x = element_text(size = 8.5),
    legend.position = "top",
    panel.grid.minor = element_blank()
  )

print(p)
# Journal submission files: vector PDF + 1000-dpi PNG; no title in the image (caption goes in the manuscript)
ggsave("Figure_4.pdf", p, width = 9, height = 5.2, device = cairo_pdf)
ggsave("Figure_4.png", p, width = 9, height = 5.2, dpi = 1000)

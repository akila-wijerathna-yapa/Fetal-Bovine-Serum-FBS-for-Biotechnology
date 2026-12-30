# Fig. 3 - Inter-batch variability of key PUFAs in commercial FBS (Koch et al., 2021)
# Run in Positron: set working directory to the folder containing /data, then source this file.

# install.packages(c("ggplot2", "readr", "tidyr", "dplyr"))
library(ggplot2)
library(readr)
library(tidyr)
library(dplyr)

df <- read_csv("data/fig3_pufa_variability.csv", show_col_types = FALSE)

df_long <- df %>%
  pivot_longer(
    cols = c(linoleic_18_2n6_uM, arachidonic_20_4n6_uM, epa_20_5n3_uM, dha_22_6n3_uM),
    names_to = "fatty_acid",
    values_to = "concentration_uM"
  ) %>%
  mutate(
    fatty_acid = recode(fatty_acid,
      linoleic_18_2n6_uM   = "Linoleic acid (18:2n6)",
      arachidonic_20_4n6_uM = "Arachidonic acid (20:4n6)",
      epa_20_5n3_uM        = "Eicosapentaenoic acid (20:5n3)",
      dha_22_6n3_uM        = "Docosahexaenoic acid (22:6n3)"
    ),
    fatty_acid = factor(fatty_acid, levels = c(
      "Linoleic acid (18:2n6)", "Arachidonic acid (20:4n6)",
      "Eicosapentaenoic acid (20:5n3)", "Docosahexaenoic acid (22:6n3)"
    )),
    batch_label = paste0(batch, "\n(", ifelse(standardization == "standardized", "std.", "non-std."), ")"),
    batch_label = factor(batch_label, levels = unique(batch_label))
  )

p <- ggplot(df_long, aes(x = batch_label, y = concentration_uM, fill = fatty_acid)) +
  geom_col(position = position_dodge(width = 0.8), width = 0.75, color = "grey30", linewidth = 0.2) +
  scale_fill_manual(values = c("#4472C4", "#ED7D31", "#70AD47", "#FFC000")) +
  labs(
    x = "FBS batch (company / standardization status)",
    y = expression(paste("Concentration (", mu, "M)")),
    fill = NULL
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "top",
    legend.text = element_text(size = 8),
    panel.grid.minor = element_blank()
  )

print(p)
# Journal submission files: vector PDF + 1000-dpi PNG; no title in the image (caption goes in the manuscript)
ggsave("Figure_3.pdf", p, width = 9, height = 5.2, device = cairo_pdf)
ggsave("Figure_3.png", p, width = 9, height = 5.2, dpi = 1000)

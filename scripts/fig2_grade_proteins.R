# Fig. 2 - Protein identifications by commercial FBS grade (Wijerathna-Yapa & Sokolenko, 2026)
# Run in Positron: set working directory to the folder containing /data, then source this file.

library(ggplot2)
library(readr)

df <- read_csv("data/fig2_grade_proteins.csv", show_col_types = FALSE)
df$grade <- factor(df$grade, levels = df$grade)  # preserve order

p <- ggplot(df, aes(x = grade, y = proteins_identified, fill = grade)) +
  geom_col(color = "grey30", width = 0.65, show.legend = FALSE) +
  geom_text(aes(label = proteins_identified), vjust = -0.4, size = 4, fontface = "bold") +
  scale_fill_manual(values = c("#C9A0DC", "#9DC3E6", "#F4B183", "#A9D18E")) +
  scale_y_continuous(limits = c(0, 1150), expand = c(0, 0)) +
  labs(
    x = NULL,
    y = "Number of proteins identified"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    axis.text.x = element_text(size = 9, lineheight = 0.9),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank()
  )

print(p)
# Journal submission files: vector PDF + 1000-dpi PNG; no title in the image (caption goes in the manuscript)
ggsave("Figure_2.pdf", p, width = 7.5, height = 5, device = cairo_pdf)
ggsave("Figure_2.png", p, width = 7.5, height = 5, dpi = 1000)

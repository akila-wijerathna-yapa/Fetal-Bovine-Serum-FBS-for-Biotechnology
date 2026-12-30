# Fig. 1 - Scale of FBS protein identification across proteomic studies (2006-2026)
# Run in Positron: set working directory to the folder containing /data, then source this file.

# install.packages(c("ggplot2", "readr")) # uncomment if needed
library(ggplot2)
library(readr)

df <- read_csv("data/fig1_protein_counts.csv", show_col_types = FALSE)
df$label <- factor(df$label, levels = df$label)  # preserve order

p <- ggplot(df, aes(x = label, y = proteins_identified, fill = label)) +
  geom_col(color = "grey30", width = 0.7, show.legend = FALSE) +
  geom_text(aes(label = proteins_identified), vjust = -0.4, size = 4, fontface = "bold") +
  scale_fill_manual(values = c("#8FAADC", "#8FAADC", "#548235", "#A9D18E")) +
  scale_y_continuous(limits = c(0, max(df$proteins_identified) * 1.15), expand = c(0, 0)) +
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
ggsave("Figure_1.pdf", p, width = 8, height = 5.2, device = cairo_pdf)
ggsave("Figure_1.png", p, width = 8, height = 5.2, dpi = 1000)

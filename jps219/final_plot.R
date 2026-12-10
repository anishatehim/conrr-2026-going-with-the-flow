install.packages("ggplot2")
library(ggplot2)

plot1 <- ggplot(DATA, aes(x = age, y = circumference,
                          colour = factor(Tree), group = Tree)) +
  geom_line(linewidth = 1) +
  geom_point(size = 4) +
  scale_colour_brewer(
    palette = "Dark2",
    breaks = as.character(1:5),
    labels = paste(1:5)
  ) +
  labs(
    title = "Changes in tree circumference over time",
    x = "Age",
    y = "Circumference",
    colour = "Tree"
  ) +
  guides(colour = guide_legend(nrow = 1)) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    panel.grid.minor = element_blank(),
    legend.position = "bottom"
  )

plot1


plot2 <- ggplot(DATA, aes(x = temperature, y = circumference,
                          colour = factor(Tree))) +
  geom_point(size = 4, alpha = 0.8) +
  scale_colour_brewer(
    palette = "Dark2",
    breaks = as.character(1:5),
    labels = paste("Tree", 1:5)
  ) +
  labs(
    title = "Tree circumference by temperature",
    x = "Temperature",
    y = "Circumference",
    colour = "Tree"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    panel.grid.minor = element_blank(),
    legend.position = "bottom"
  )

plot2

install.packages("patchwork")
library(patchwork)

final_plot <- plot1 + plot2
ggsave("final_plot.png")

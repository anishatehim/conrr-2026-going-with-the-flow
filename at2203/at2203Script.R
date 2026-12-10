install.packages("here")
library(here)
library(ggplot2)
library(gridExtra)
here()
tree_data <- readRDS("/Users/anishatehim/Desktop/RMarkdown/UpdateFigure/data/data.rds")
tree_data <- as.data.frame(tree_data)
tree_data$Tree <- factor(tree_data$Tree,
                             levels = c("1", "2", "3", "4", "5"),
                             ordered = TRUE)



p1 <- ggplot(tree_data, aes(x = factor(age), y = circumference,
                            color = factor(Tree), group = Tree)) +
  geom_point(size = 3) +
  geom_line() +
  theme_minimal() +
  labs(color = "Tree", x = "Age of Tree (days)", y = "Circumference",
       title = "Age of Trees by Circumference, For Each Tree")
p1
p2 <- ggplot(tree_data, aes(x = factor(age), y = temperature)) +
  geom_boxplot(fill = "lightblue", alpha = 0.6, outlier.shape = NA) +
  geom_jitter(width = 0.15, size = 2, alpha = 0.7) +
  theme_minimal() +
  labs(title = "Temperature Distribution at Each Measurement Age",
       x = "Age of Tree (days)", y = "Temperature (C)")
p2
plot_combined <- grid.arrange(p1, p2, ncol = 1)
ggsave(
  "plot.png", 
  plot = plot_combined,
  device = "png",
  path=here("at2203"),
  width = 13,
  height=10)




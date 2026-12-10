library("here")
library("ggplot2")

DATA <- readRDS(here("data","data.rds"))

ghw28_plot <- ggplot(DATA, aes(x=age, y=circumference, color=Tree)) +
  geom_line() +
  theme_minimal() +
  scale_color_brewer(palette = "Accent") +
  ggtitle("Plot of tree age and circumference")

ggsave("ghw28.png")

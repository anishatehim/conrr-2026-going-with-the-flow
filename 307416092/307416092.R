library(here)
library(ggplot2)

DATA <- readRDS(here("data", "data.rds"))
DATA$Tree <- factor(DATA$Tree)          


p1 <- ggplot(DATA, aes(x = age, y = circumference, colour = Tree)) +
  geom_line(linewidth = 0.8, alpha = 0.85) +
  geom_point(size = 2) +
  scale_x_continuous(breaks = unique(DATA$age)) +
  labs(title = "Circumference growth of five individual orange trees",
       x = "Age (days)", y = "Circumference (mm)", colour = "Tree ID") +
  theme_minimal(base_size = 12) +
  theme(legend.position = "bottom",
        panel.grid.minor = element_blank())


p2 <- ggplot(DATA, aes(x = age, y = temperature)) +
  geom_boxplot(aes(group = age), width = 60, fill = "grey90",
               colour = "grey40", outlier.shape = NA, alpha = 0.8) +
  geom_jitter(aes(colour = Tree), width = 25, size = 1.8, alpha = 0.85) +
  scale_x_continuous(breaks = unique(DATA$age)) +
  labs(title = "Measurement-day temperature shows no monotonic age trend",
       x = "Age (days)", y = "Temperature (°C)", colour = "Tree ID") +
  theme_minimal(base_size = 12) +
  theme(legend.position = "bottom",
        panel.grid.minor = element_blank())


png(here("307416092", "plot_circumference.png"), width = 900, height = 650, res = 150)
print(p1)
dev.off()

png(here("307416092", "plot_temperature.png"), width = 900, height = 650, res = 150)
print(p2)
dev.off()
data <- readRDS("data/data.rds")
library(here)
library(ggplot2)
png(filename=here("lm2231","newplot.png"),width=800,height=800,res=72*2)
ggplot(data, aes(x = age, y = circumference, colour = Tree)) +
  geom_point(alpha = 0.7, size = 2) +
  geom_smooth(se=FALSE) +
  labs(
    x = "Age (years)",
    y = "Circumference (inches)",
    colour = "Tree type",
    title = "Tree growth by species"
  ) +
  theme_minimal()
dev.off() 




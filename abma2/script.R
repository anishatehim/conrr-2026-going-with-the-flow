library(here)
library(ggplot2)

data <- readRDS(here("data", "data.rds"))
png(here("abma2", "myplot.png"), width = 800, height = 600)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))



ggplot(data, aes(x = age, y = circumference, colour = factor(Tree))) +
  geom_line() + geom_point() +
  labs(colour = "Tree")


dev.off()


install.packages("here")
library(here)
here()
here("data.rds")
dataset <- readRDS("/Users/oloche/PHS/Michealmas/ConRR/Session/conrr-2026-going-with-the-flow/data/data.rds")

library(ggplot2)

here("10-plot.r")
png(filename=here("joa29","Oloche's Plot.png"),width=800,height=1200,bg="gold",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))
ggplot(dataset, aes(x = age, y = circumference, colour = Tree)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 3) +
  theme_minimal() +
  labs(title = "Trees Growth Over Time",
       x = "Age (days)",
       y = "Circumference (mm)")
dev.off()

View(dataset)

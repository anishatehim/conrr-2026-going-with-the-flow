library("here")
library(ggplot2)

DATA <- readRDS(here("data","data.rds"))

png(filename=here("rd717","rd717.png"),width=800,height=800,res=72*2)
DATA$Tree <- factor(DATA$Tree, levels=c(1,2,3,4,5))
ggplot(DATA, aes(x=age, y=circumference, color=Tree, group=Tree)) +
  geom_line(linewidth = 1) +
  labs(
    title = "Tree Circumference Growth Over Age",
    x = "Age",
    y = "Circumference",
    color = "Tree",
  ) + 
  theme_minimal()
dev.off()




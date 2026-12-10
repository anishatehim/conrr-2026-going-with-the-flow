
install.packages("here")
library(here)

install.packages("ggplot2")
library(ggplot2)

DATA <- readRDS(here("data","data.rds"))

png (filename=here("cp702","cp702.png"), width=800 , height=800)

DATA$Tree <- factor(DATA$Tree, levels = c(1, 2,3, 4,5))
ggplot(data = DATA, aes(x=age,y=circumference, color = Tree, group=Tree)) +
  geom_line(linewidth = 1) +
  labs(
    title = "Circumference of Tree Change as it Ages",
    x= "Age of Tree (Days?)",
    y= "Circumference of Tree",
    color="Tree ID"
  )

dev.off()


  

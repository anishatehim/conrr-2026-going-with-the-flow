library("here")
library("ggplot2")

DATA <- readRDS(here("data","data.rds"))

png(filename=here("pak39","plot.png"),width=800,height=1200,bg="white",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(3,3))
boxplot(circumference ~ age, data=DATA)
boxplot(temperature ~ age, data=DATA)
dev.off()



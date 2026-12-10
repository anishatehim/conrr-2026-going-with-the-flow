library("here")

DATA <- readRDS(here("data","data.rds"))

png(filename=here("test123","plot.png"),width=800,height=1200,bg="lightblue",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))
boxplot(circumference ~ age, data=DATA)
boxplot(temperature ~ age, data=DATA,col="red")
dev.off()

library("here")
here()
dataset <- readRDS(here("data","data.rds"))
png(filename=here("Hjo31","plot.png"),width=800,height=1200,bg="white",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(1,1))
boxplot(circumference ~ age, data=dataset, col="grey90", las=1, xlab="Age", 
        ylab="Circumference", main="Circumference by age")

boxplot(temperature ~ age, data=dataset, col="lightgreen", las=1, xlab="Age", 
        ylab="Temperature", main="Temperature by age")
dev.off()

install.packages("here")

library("here")

DATA <- readRDS(here("data","data.rds"))

png(filename=here("hab71","plot.png"),width=800,height=1800,bg="beige",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(2,1))
boxplot(circumference ~ age, data=DATA, 
        col="lightgreen", 
        main="Tree growth", 
        xlab="Age (days)", 
        ylab="Circumference (mm)")
boxplot(temperature ~ age, data=DATA
        , col="pink", 
        main="Temperature", 
        xlab="Age (days)", 
        ylab="Temperature")
dev.off()


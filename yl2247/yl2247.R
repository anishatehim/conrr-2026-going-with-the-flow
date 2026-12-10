DATA <- readRDS(here("data", "data.rds"))

png(filename=here("yl2247","plot.png"),
    width=800,height=1200,res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(1,1))
boxplot(circumference ~ age, data=DATA, col="lightblue1",
        main="Boxplot of circumference across age groups")
boxplot(temperature ~ age, data=DATA,col="lightblue1",
        main="Boxplot of temperature across age groups")
dev.off()
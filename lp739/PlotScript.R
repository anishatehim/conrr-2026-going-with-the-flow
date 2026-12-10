library("here")

DATA <- readRDS(here("data","data.rds"))
Age_Years <- floor((DATA$age)/365)
png(filename=here("test123","plot.png"),width=800,height=1200,bg="white",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(10,10))
boxplot(circumference ~ age, data=DATA,
        main = "Head Circonference over time",
        col="turquoise",
        xlab = "Age in Years", 
        ylab = "Head Circomference in mm")
boxplot(temperature ~ age, data=DATA,
        main = "Temperature over time",
        col="forestgreen",
        ylab = "Temperature Celsius",
        xlab = "Age in Years")
dev.off()


library("here")
DATA <- readRDS(here("data","data.rds"))
png(filename=here("test123","ma2285plot.png"),width=800,height=1800,bg="white",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(4,4))
years<-floor(DATA$age/365)
boxplot(circumference ~ years, data=DATA, col="blue", main = "Trunk Age and Circumference",
        ylab = "Trunk Circumference (mm)", xlab ="Age (years)", ylim= c(0,250))
boxplot(temperature ~ years, data=DATA,col="red", main = "Trunk Age and Temperature",
        ylab = "Temperature (celsius)", xlab ="Age (years)", ylim= c(15,28))
dev.off()
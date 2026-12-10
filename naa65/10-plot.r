library("here")

DATA <- readRDS(here("data","data.rds"))

png(filename=here("test123","plot.png"),width=1400,height=2000,bg="white",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(10,10))

ageyrs <- floor((DATA$age)/365)

boxplot(circumference ~ ageyrs, data=DATA, col="lightblue", 
        main="Circumference by Age", 
        xlab="Age (years)",
        ylab="Circumference")
boxplot(temperature ~ ageyrs, data=DATA,col="pink", main = "Temperature by Age", 
        xlab="Age (years)",
        ylab="Temperature (celcius)")
dev.off()

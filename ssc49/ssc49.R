library("here")
here()

dataset <- readRDS(here("data","data.rds"))

str(dataset)

png(filename=here("ssc49","plot.png"),width=800,height=1200,bg="white",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(1,1))
boxplot(circumference ~ age, data=dataset,col="#E3D5B8", main="Tree circumference by age")
boxplot(temperature ~ age, data=dataset,col="#A7BED3", main="Tree temperature by age")
dev.off()

class(dataset$age)
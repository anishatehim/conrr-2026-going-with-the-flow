library("here")
library(ggplot2)

DATA <- readRDS(here("data","data.rds"))
?readRDS

png(filename=here("sra45","plot.png"),width=800,height=800,res=72*2)
#layout(mat=matrix(1:2,nrow=2),heights=c(3,1))

ggplot(data=DATA, aes(x=age, y=circumference)) + geom_smooth()
dev.off()

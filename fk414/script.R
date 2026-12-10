
install.packages("ggplot2")
library(ggplot2)
library(here)

DATA <- readRDS(here("data","data.rds"))
str(DATA)
summary(DATA)

png(filename=here("fk414","myplot.png"),width=800,height=1200,bg="lightblue",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))

ggplot(data = DATA, mapping = aes(age,circumference, colour=(factor(Tree))))+geom_point(size = 1)+ geom_line()+
  labs(title = "Change in Tree circumference")
dev.off()

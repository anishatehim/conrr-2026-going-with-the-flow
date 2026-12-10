data<-readRDS("data/data.rds")
library(here)
library(ggplot2)

png(filename=here("0556","newplot.png"),width=1000,height=1000,res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))
ggplot(data, aes(age, circumference))+
  geom_point()+
  facet_grid(cols=vars(Tree)) +
  labs(title="Relationship between age (years) and circumference (cm) by tree type", x="Age (years)", y="Circumference (cm)") 
dev.off()

library (ggplot2)
ggplot (data,aes(age, circumference))+
  geom_point()+
  facet_grid (cols=vars(Tree))

ggplot (data, aes (age, circumference, col=Tree))+
  geom_point()

png(filename=here("2217","newplot.png"),width=800,height=1200,res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))
ggplot (data, aes (age, circumference, col=Tree))+
  geom_point()
dev.off()
DATA
str(DATA)
summary(DATA)
?plot

png(filename=here("bak43","myplot.png"),width=800,height=1200,bg="lightblue",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))
ggplot(DATA, mapping=aes(x=age,y=circumference,colour= factor(Tree))) +geom_point()+geom_line()+ labs(title= "PLOT FOR CIRCUMFERENCE AGAINST AGE")
ggplot(DATA, mapping=aes(age,temperature,colour=factor(Tree)))+geom_point()+geom_line()+ labs(title = "Plot for Temperature Against Age")
?boxplot
boxplot(temperature~age,data=DATA)
dev.off()



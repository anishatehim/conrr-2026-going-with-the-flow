install.packages("here") ## Load here function
library(here)
?here
here()
install.packages("readRDS")
## Load dataset
mydata <- readRDS("/Users/dr.danielayodele/Documents/MPhil PHS/ConRR/ConRR Class/conrr-2026-going-with-the-flow/data/data.rds")                 




# My plots ----------------------------------------------------------------

install.packages("ggplot2")
library(ggplot2)


ggplot(mydata, aes(x = Tree, y = circumference)) +
  geom_boxplot()

ggplot(mydata, aes(x = Tree, y = age)) +
  geom_boxplot()

ggplot(mydata, aes(x = Tree, y = temperature)) +
  geom_boxplot()


png(filename=here("da651","plot.png"),width=800,height=1200,bg="white",res=72*2)
layout(mat=matrix(1:2,nrow=1),heights=c(3,1))
ggplot(mydata, aes(x = age, y = circumference, colour = Tree)) +
  geom_line(linewidth = 1.5) +
  geom_point(size = 3) +
  theme_classic() +
  labs(title = "Growth of Trees Over Time",
       x = "Age (days)",
       y = "Circumference (mm)")
dev.off()

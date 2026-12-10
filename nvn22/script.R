library("here")
Data <- readRDS(here("data","data.rds"))
Data
install.packages("ggplot2")
library("ggplot2")
png(filename=here("nvn22","myplot.png"),width=800,height=1200,bg="lightblue",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))
ggplot(Data, aes(x=age, y=circumference, col=Tree)) +
  geom_line()+ labs(title="plot of tree circumference by age", x="tree age", y="treecircumference")
x.minmax <- range(Data$temperature)
y.minmax <- range(Data$circumference)
#plotting temperature vs circumference for each tree type
png(filename=here("nvn22","myplot2.png"),width=800,height=1200,bg="lightblue",res=72*2)
   # outer margin for overall title

plot(temperature ~ circumference, data = Data, subset = Tree == "1",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 1",
     xlab = "Circumference",
     ylab = "Temperature")

plot(temperature ~ circumference, data = Data, subset = Tree == "2",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 2",
     xlab = "Circumference",
     ylab = "Temperature")

plot(temperature ~ circumference, data = Data, subset = Tree == "3",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 3",
     xlab = "Circumference",
     ylab = "Temperature")

plot(temperature ~ circumference, data = Data, subset = Tree == "4",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 4",
     xlab = "Circumference",
     ylab = "Temperature")

plot(temperature ~ circumference, data = Data, subset = Tree == "5",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 5",
     xlab = "Circumference",
     ylab = "Temperature")

# Overall title
mtext("Variation in Temperature with Circumference for Each Tree",
      side = 3, outer = TRUE, cex = 1.5, font = 2)


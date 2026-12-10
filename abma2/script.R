library(here)
library(ggplot2)

data <- readRDS(here("data", "data.rds"))
png(here("abma2", "myplot.png"), width = 800, height = 600)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))



ggplot(data, aes(x = age, y = circumference, colour = factor(Tree))) +
  geom_line() + geom_point() +
  labs(colour = "Tree")


dev.off()

png(here("abma2", "myplot2.png"), width = 800, height = 600)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))

x.minmax <- range(data$temperature)
y.minmax <- range(data$circumference)
par(mfrow = c(3, 2),
    oma = c(0, 0, 4, 0))   # outer margin for overall title

plot(temperature ~ circumference, data = data, subset = Tree == "1",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 1",
     xlab = "Circumference",
     ylab = "Temperature")

plot(temperature ~ circumference, data = data, subset = Tree == "2",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 2",
     xlab = "Circumference",
     ylab = "Temperature")

plot(temperature ~ circumference, data = data, subset = Tree == "3",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 3",
     xlab = "Circumference",
     ylab = "Temperature")

plot(temperature ~ circumference, data = data, subset = Tree == "4",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 4",
     xlab = "Circumference",
     ylab = "Temperature")

plot(temperature ~ circumference, data = data, subset = Tree == "5",
     xlim = y.minmax, ylim = x.minmax, type = "l",
     main = "Tree 5",
     xlab = "Circumference",
     ylab = "Temperature")

# Overall title
mtext("Variation in Temperature with Circumference for Each Tree",
      side = 3, outer = TRUE, cex = 1.5, font = 2)

dev.off()

install.packages("here")
library(here)


data <- readRDS(here("data","data.rds"))

png(filename=here("gd503","gd_plot.png"),width=1500,height=900,res=72*2)

par(mfrow=c(1,2))
plot(circumference ~ age, col = Tree, data=data, main = "Tree circumference by age")
legend("topright", legend = levels(as.factor(data$Tree)),
       col = seq_along(levels(as.factor(data$Tree))), pch = 19, title = "Tree")
plot(temperature ~age, col = Tree, data = data, main = "Temperature (C) by tree age")
legend("topright", legend = levels(as.factor(data$Tree)),
       col = seq_along(levels(as.factor(data$Tree))), pch = 19, title = "Tree")


dev.off()

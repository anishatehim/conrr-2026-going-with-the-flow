install.packages("here")
library(here)
flow.data <- readRDS(here("data", "data.rds"))

flow.data


png(filename = here("tfee2", "plot.png"), width = 800, height = 1200, bg = "lightgreen", res = 72*2)
par(mfrow = c(2, 1))
plot(circumference ~ age, data = flow.data, main = "Tree circumference and temperature by age", xlab = "Age (days)", ylab = "Circumference (cm)")
abline(lm(circumference ~ age, data = flow.data), col = "orange", lwd = 2)
plot(temperature ~ age, data = flow.data, xlab = "Age (days)", ylab = "Temperature (degrees C)")
abline(lm(temperature ~ age, data = flow.data), col = "orange", lwd = 2)
dev.off()

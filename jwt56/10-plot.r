library("here")

DATA <- readRDS(here("data", "data.rds"))
DATA$ageyrs <- floor(DATA$age / 365)  

png(here("test123", "plot.png"),
    width = 800, height = 1200, res = 144, bg = "lightblue")

layout(matrix(1:2, nrow = 2))
par(las = 1, mgp = c(2.8, 0.6, 0), tcl = -0.3,
    cex.axis = 0.85, cex.lab = 1)

## Top panel
par(mar = c(1, 4.5, 2.5, 1))
boxplot(circumference ~ ageyrs, data = DATA,
        xaxt = "n", xlab = "",
        ylab = "Circumference (mm)",
        main = "Circumference by age")

## Bottom panel
par(mar = c(4.5, 4.5, 1.5, 1))
boxplot(temperature ~ ageyrs, data = DATA, col = "darkgreen",
        xlab = "Age (years)",
        ylab = "Temperature (°C)",
        main = "Temperature by age")

dev.off()
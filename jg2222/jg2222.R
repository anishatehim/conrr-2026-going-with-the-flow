install.packages("here")
library(here)

data <- readRDS(here("data","data.rds" ))

library(ggplot2)

p1<-ggplot(DATA, aes(x=factor(age), y = circumference)) +
  geom_boxplot(fill = "lightblue") +
  labs(
    title = "Circumference by age",
    x = "Age",
    y = "Circumference"
  ) +
  theme_bw()

p2<-ggplot(DATA, aes(x = factor(age), y = temperature)) +
  geom_boxplot(fill ="lightblue") +
  labs(
    title = "Temperature by age",
    x = "Age",
    y = "Temperature"
  ) +
  theme_bw()

png(filename = here("jg2222", "plot.png"),
    width = 1200,
    height = 1200,
    res = 150,
    bg = "white")

install.packages("patchwork")
library(patchwork)
print(p1 / p2)


dev.off()



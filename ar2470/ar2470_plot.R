library("here")
library(ggplot2)
library(gridExtra)

DATA <- readRDS(here("data","data.rds"))

png(filename=here("test123","plot.png"),width=800,height=1200,res=72*2)
grid.arrange(circumference.plot, temperature.plot)

circumference.plot <- ggplot(DATA, mapping = aes(age, circumference)) + 
  stat_smooth(colour = "red") + 
  labs(x = "Age (Days)",
       y = "Circumference (inches)",
       title = "Age of Tree and Circumference", caption = "ConRR Plot")

temperature.plot <- ggplot(DATA, mapping = aes(age, temperature)) + 
  stat_smooth(colour = "red") + 
  labs(x = "Age (Days)",
       y = "Temperature (degrees celsius)",
       title = "Age of Tree and Temperature", caption = "ConRR Plot")

dev.off()
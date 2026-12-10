library("here")
library(ggplot2)
library(gridExtra)

DATA <- readRDS(here("data","data.rds"))

png(filename=here("test123","plot.png"),width=800,height=1200,res=72*2)
grid.arrange(circumference.plot, temperature.plot)
circumference.plot <- ggplot(DATA, mapping = aes(age, circumference)) + 
  stat_smooth(colour = "cornflowerblue") + 
  labs(x = "Age (Days)",
       y = "Circumference (Inches)",
       title = "Age of the Tree and Circumference",
       caption = "ConRR Practical")


temperature.plot <- ggplot(DATA, mapping = aes(age, temperature)) + 
  stat_smooth(colour = "cornflowerblue") + 
  labs(x = "Age (Days)",
       y = "Temperature (*C)",
       title = "Age of the Tree and Temperature",
       caption = "ConRR Practical")
dev.off()

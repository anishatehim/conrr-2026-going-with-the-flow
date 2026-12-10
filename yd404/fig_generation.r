# Load the dataset
install.packages("here")
library(here)
library(ggplot2)
install.packages("patchwork")
library(patchwork)

DATA <- readRDS(here("data", "data.rds"))

# png figure created by Simon
png(filename=here("test123","plot.png"),width=800,height=1200,bg="lightblue",res=72*2)
layout(mat=matrix(1:2,nrow=2),heights=c(3,1))
boxplot(circumference ~ age, data=DATA)
boxplot(temperature ~ age, data=DATA,col="red")
dev.off()

# View the data to have an idea of figure generation
View(DATA)
class(DATA$age)
class(DATA$Tree)
class(DATA$temperature)

# my png figure generation for the growing of circumference of trees overtime
# along with a sub figure the environmental temperature of the trees changing over time

# try to create a multiple lines plot for age vs. circumference
p1 <- ggplot(data = DATA, mapping = aes(x = age, y = circumference, color = Tree, group = Tree)) +
  geom_line(linewidth = 1) +
  xlim(0, 1600) +
  ylim(0, 220) +
  labs(title = "Change of circumferences overtime among trees",
       x = "Age", 
       y = "Circumference") +
  theme_minimal()
# try to create a multiple lines plot for age vs. temperature, varied by trees
p2 <- ggplot(data = DATA, mapping = aes(x = age, y = temperature, color = Tree, group = Tree)) +
  geom_point() +
  xlim(0, 1600) +
  labs(title = "Change of temperature overtime among trees",
       x = "Age", 
       y = "Temperature") +
  theme_minimal()

combined_plot <- p1 / p2

ggsave(
  filename = here("yd404", "plot.png"), 
  plot = combined_plot, 
  width = 800/144,
  height = 1200/144, 
  dpi = 144, 
  bg = "white"
)





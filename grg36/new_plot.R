library("here")
library("ggplot2")
DATA <- readRDS(here("data","data.rds"))

p1 <- ggplot(DATA, aes(x = age, y = circumference, color = factor(Tree, levels=1:5))) +
  geom_line() +
  geom_point() + labs(color="Tree")
p2 <- ggplot(DATA, aes(x = age, y = temperature, color = factor(Tree, levels=1:5))) +
  geom_line() +
  geom_point() + labs(color="Tree")
combined_plot <- p1 / p2
png(filename=here("grg36","new_plot.png"),width=800,height=1200,res=72*2)
print(combined_plot)
dev.off()


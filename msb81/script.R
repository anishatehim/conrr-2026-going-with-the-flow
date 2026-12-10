DATA <- readRDS(here("data","data.rds"))

table(DATA$circumference)
#the data appears to be continuous - i think it would be better to use geom_point
table(DATA$temperature)
#Also continuous

#My new plots

library(ggplot2)
plot1 <-
  ggplot(DATA, aes(x=age, y=circumference)) +
  geom_point()  +
  geom_smooth(method = "lm") +
  facet_wrap(~factor(DATA$Tree, levels = c("1", "2", "3", "4", "5"))) +
  labs(title="Relationship between age of tree and circumference",
       x = "Age (days)", y="Circumference (cm)")

plot2 <- 
  ggplot(DATA, aes(x=temperature, y=circumference, color=factor(Tree, levels = c("1", "2", "3", "4", "5")))) +
  geom_point()  +
  labs(title="Relationship between temperature and circumference",
       x = "Temperature (C)", y="Circumference (cm)",
       color = "Tree ID")

library(gridExtra)
plotcombined <- grid.arrange(plot1, plot2, nrow = 1)

#Making a png

#Commenting this out for future reference
#png(filename=here("msb81","plottest.png"),width=1600,height=800,bg="lightblue",res=72*2)
#plotcombined
#dev.off()

ggsave(
  "plottest.png",
  plot = plotcombined,
  device = "png",
  path = here("msb81"),
  width = 13,
  height = 6)

#I think these graphs make more sense

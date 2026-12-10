library("here")
library(ggplot2)
DATA <- readRDS(here("data","data.rds"))

DATA$Tree <- factor(as.character(DATA$Tree), levels = as.character(1:5))
ggplot(DATA, aes(x=DATA$age, y=DATA$circumference, alpha=DATA$temperature)) + 
  facet_grid(cols=vars(Tree), labeller = labeller(Tree = function(x) paste("Tree", x)))+
  ggtitle("age-circumference") +
  labs(x="age (yr)", y="circumference (cm)", alpha="temperature (*C)")+
  geom_point()



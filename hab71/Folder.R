library(here)
library(ggplot2)

# Load the dataset from the data folder
dat <- readRDS(here("data", "data.rds"))

# Check it loaded
head(dat)
str(dat)

# Plot trunk circumference against age, one line per tree
p <- ggplot(dat, aes(x = age, y = circumference, colour = Tree)) +
  geom_line() +
  geom_point() +
  labs(
    title = "Tree growth over time",
    x = "Age (days since 31 Dec 1968)",
    y = "Trunk circumference (mm)",
    colour = "Tree"
  ) +
  theme_minimal()

# Save the plot as a PNG in this folder (PNG files are ignored by git)
png(filename = here("hab71", "plot.png"), width = 800, height = 600)
print(p)
dev.off()

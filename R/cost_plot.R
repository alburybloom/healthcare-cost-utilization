library(ggplot2)
df <- read.csv('data/synthetic/hospital_costs.csv')
ggplot(df, aes(x=Length_Of_Stay, y=Total_Cost)) +
  geom_point(alpha=.5) + theme_minimal() +
  labs(title='Hospital Costs vs. Length of Stay')
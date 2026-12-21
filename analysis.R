install.packages("readr")
install.packages("dplyr")
library(readr)
library(dplyr)

car_data <- read_csv("data_raw/car_data.csv")

str(car_data)
summary(car_data)
colSums(is.na(car_data))

names(car_data) <- c("id", "region", "car_model", "claims", "satisfaction", "market")

car_data %>% count(region)

car_data %>% 
  group_by(car_model) %>% 
  summarise(avg_claims = mean(claims, na.rm = TRUE)) %>%
  arrange(desc(avg_claims))

car_data %>% 
  group_by(car_model) %>% 
  summarise(avg_satisfaction = mean(satisfaction, na.rm = TRUE)) %>%
  arrange(desc(avg_satisfaction))

car_data %>% 
  group_by(region, car_model) %>% 
  summarise(avg_claims = mean(claims, na.rm = TRUE)) %>%
  arrange(desc(avg_claims))

car_data <- car_data %>%
  mutate(claims_level = ifelse(claims > 5, "High", "Low"))

car_data %>% count(claims_level)

dir.create("data_clean", showWarnings = FALSE)
write_csv(car_data, "data_clean/car_data_clean.csv")

boxplot(claims ~ car_model, data = car_data,
        main = "Warranty Claims by Car Model",
        ylab = "Claims",
        xlab = "Car Model")

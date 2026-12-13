library(robustbase)
library(MASS)
data <- read.csv("data_counterfeit.csv")

# Inspect structure
str(data)
# Select relevant numeric columns
data_num <- data[, c("Length", "Left", "Right", "Bottom", "Top", "Diagonal")]

mve_result <- cov.mve(data_num)
# Robust center (location)
mve_result$center

# Robust covariance matrix
mve_result$cov

# Indices of the best subset (used for estimation)
mve_result$best

# Optional: Distance of all points from the robust center
robust_mahal <- mahalanobis(data_num, mve_result$center, mve_result$cov)

# Identify potential outliers (based on Chi-squared threshold)
cutoff <- qchisq(0.975, df = ncol(data_num))
which(robust_mahal > cutoff)

plot(robust_mahal, main = "Robust Mahalanobis Distances (MVE)")
abline(h = cutoff, col = "red", lty = 2)

dat_count<- read.csv("data_counterfeit.csv")

str((dat_count))

data_num <- dat_count[, c("Length", "Left", "Right", "Bottom", "Top", "Diagonal")]


mean_dat<- colMeans(data_num)
cov_matrix<- cov(data_num)

mahal_dist <- mahalanobis(data_num, center = mean_dat, cov = cov_matrix)
cutoff<- qchisq(0.975, df = ncol(data_num))

outliers<- which(mahal_dist> outliers)
print(outliers)

plot(mahal_dist, main = "Outlier Detection using Mahalanobis Distance", ylab = "Distance")
abline(h = cutoff, col = "#e34114", lty = 2)


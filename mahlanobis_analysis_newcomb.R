speed<- c(28,26, 33, 24, 34, -44, 27, 16, 40, -2,
          29, 22, 24, 21, 25, 30, 23, 29, 31, 19,
          24, 20, 36, 32, 36, 28, 25, 21, 28, 29,
          37, 25, 28, 26, 30, 32, 36, 26, 30, 22,
          36, 23, 27, 27, 28, 27, 31, 27, 26, 33,
          26, 32, 32, 24, 39, 28, 24, 25, 32, 25,
          29, 27, 28, 29, 16, 23 )


samp_mean<- mean(speed)
samp_sd<- sd(speed)
print(samp_mean)
print(samp_sd)
maha_dist<- (speed-samp_mean)/samp_sd
maha_dist_sq<- (speed-samp_mean)^2/samp_sd^2

cutoff<- qchisq(0.975,df=1)
print(cutoff)
outliers= which(maha_dist_sq > cutoff)
print(outliers)

plot(maha_dist_sq, col="#e34114",xlab="Newcomb's Speed of light",
     ylab="Squared Mahalanobis Distance")
abline(h=cutoff,col="blue",lty=2)

plot(density(speed), main = "Newcomb's Speed of Light with Outlier Marked",
     xlab = "Speed(nanoseconds)", col = "darkgreen", lwd = 2)
points(speed[outliers], rep(0, length(outliers)), col = "red", pch = 19)
legend("topleft", legend = "Outlier(s)", col = "red", pch = 19)
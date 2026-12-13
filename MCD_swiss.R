library(robustbase)

data<- read.csv("swiss_data(1).csv")

vars<- c("Length","Left","Right","Bottom","Top","Diagoanl")

dat_gen<- read.csv("data_genuine.csv")

mcd_res<- covMcd(dat_gen)
print(mcd_res)

print(mve_res)

dat_count<- read.csv("data_counterfeit.csv")

mcd_res2<- covMcd(dat_count)
print(mcd_res2)





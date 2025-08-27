####--------------------------------------------------------------------------------------------------------------------####
####----------------------------                                                         -------------------------------####
####----------------------------      Resource Selection Probability Funtion Analysis    -------------------------------####
####----------------------------                                                         -------------------------------####
####--------------------------------------------------------------------------------------------------------------------####

rm(list=ls())

#### Loading libraries ####
library(ResourceSelection)

#### Loading data ####
load("rsf.data.r2.w.RData") 
load("rsf.data.r2.s.RData")
load("rsf.data.r4.w.RData")
load("rsf.data.r4.s.RData")

## Check the data
str(rsf.data.r2.w) 
str(rsf.data.r2.s)
str(rsf.data.r4.w)
str(rsf.data.r4.s)

#### Running the models ####
## region 2 winter
rspf.r2.w1 <- rspf(presence ~ elev.s + tri.s + field.s + 
                     pubroads.s + forroads.s,data=rsf.data.r2.w,m=0,B=10)
summary(rspf.r2.w1)
mep(rspf.r2.w1)

## region 2 summer
rspf.r2.s1 <- rspf(presence ~ elev.s + tri.s + field.s + 
                     pubroads.s + forroads.s,data=rsf.data.r2.s,m=0,B=10)
summary(rspf.r2.s1)
mep(rspf.r2.s1)

## region 4 winter
rspf.r4.w1 <- rspf(presence ~ elev.s + tri.s + field.s + 
                     pubroads.s + forroads.s,data=rsf.data.r4.w,m=0,B=10)
summary(rspf.r4.w1)
mep(rspf.r4.w1)

## region 4 summer
rspf.r4.s1 <- rspf(presence ~ elev.s + tri.s + field.s + 
                     pubroads.s + forroads.s,data=rsf.data.r4.s,m=0,B=10)
summary(rspf.r4.s1)
mep(rspf.r4.s1)

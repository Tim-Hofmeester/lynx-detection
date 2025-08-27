####--------------------------------------------------------------------------------------------------------------------####
####----------------------------                              -------------------------------####
####----------------------------      Occupancy Analysis      -------------------------------####
####----------------------------                              -------------------------------####
####--------------------------------------------------------------------------------------------------------------------####

rm(list=ls())

#### Loading libraries ####
library(unmarked);library(ubms)

#### Loading data ####
## Detection histories
load("detec.hist.r2.w.RData")
load("detec.hist.r2.s.RData")
load("detec.hist.r4.w.RData")
load("detec.hist.r4.s.RData")

## covariate data
load("ct.loc.covs.r2.w.RData")
load("ct.loc.covs.r2.s.RData")
load("ct.loc.covs.r4.w.RData")
load("ct.loc.covs.r4.s.RData")

#### Running the models ####
## Get data in unmarked format
umf.r2.w <- unmarkedFrameOccu(y=y.r2.w, siteCovs=ct.loc.covs.r2.w2)
umf.r2.s <- unmarkedFrameOccu(y=y.r2.s, siteCovs=ct.loc.covs.r2.s2)
umf.r4.w <- unmarkedFrameOccu(y=y.r4.w, siteCovs=ct.loc.covs.r4.w2)
umf.r4.s <- unmarkedFrameOccu(y=y.r4.s, siteCovs=ct.loc.covs.r4.s2)

## Check objects
summary(umf.r4.s)
plot(umf.r4.s)

## Run the models - first with covariates
# Region 2 winter
m1.r2.w <- stan_occu(~micro+tri.s ~elev.s+tri.s+field.s+year+(1|LOKID),
                     data=umf.r2.w, chains=5, iter=80000, cores=6, seed=123)

m1.r2.w
plot_effects(m1.r2.w,"state")
plot_effects(m1.r2.w,"det")

# check model fit
loo(m1.r2.w)
gofm1.r2.w<- gof(m1.r2.w)
gofm1.r2.w

# Region 2 summer
m1.r2.s <- stan_occu(~micro+tri.s ~elev.s+tri.s+field.s+year+(1|LOKID),
                     data=umf.r2.s, chains=5, iter=80000, cores=6, seed=123)

m1.r2.s
plot_effects(m1.r2.s,"state")
plot_effects(m1.r2.s,"det")

# check model fit
loo(m1.r2.s)
gofm1.r2.s <- gof(m1.r2.s)
gofm1.r2.s

# Region 4 winter
m1.r4.w <- stan_occu(~micro+tri.s ~elev.s+tri.s+field.s+year+(1|LOKID),
                     data=umf.r4.w, chains=5, iter=80000, cores=6, seed=123)

m1.r4.w
plot_effects(m1.r4.w,"state")
plot_effects(m1.r4.w,"det")

# check model fit
loo(m1.r4.w)
gofm1.r4.w <- gof(m1.r4.w)
gofm1.r4.w

#Region 4 summer
m1.r4.s <- stan_occu(~micro+tri.s ~elev.s+tri.s+field.s+year+(1|LOKID),
                     data=umf.r4.s, chains=5, iter=80000, cores=6, seed=123)

m1.r4.s
plot_effects(m1.r4.s,"state")
plot_effects(m1.r4.s,"det")

# check model fit
loo(m1.r4.s)
gofm1.r4.s <- gof(m1.r4.s)
gofm1.r4.s

## Run the models - second with independent data
#Region 2 winter
m2.r2.w <- stan_occu(~micro+tri.s ~logit.use.s+d.lynx.obs.s+year+(1|LOKID),
                     data=umf.r2.w, chains=5, iter=80000, cores=6, seed=123)

m2.r2.w
plot_effects(m2.r2.w,"state")
plot_effects(m2.r2.w,"det")

# check model fit
loo(m2.r2.w)
gofm2.r2.w <- gof(m2.r2.w)
gofm2.r2.w

#Region 2 summer
m2.r2.s <- stan_occu(~micro+tri.s ~logit.use.s+d.lynx.obs.s+year+(1|LOKID),
                     data=umf.r2.s, chains=5, iter=80000, cores=6, seed=123)

m2.r2.s
plot_effects(m2.r2.s,"state")
plot_effects(m2.r2.s,"det")

# check model fit
loo(m2.r2.s)
gofm2.r2.s <- gof(m2.r2.s)
gofm2.r2.s

#Region 4 winter
m2.r4.w <- stan_occu(~micro+tri.s ~logit.use.s+d.lynx.obs.s+year+(1|LOKID),
                     data=umf.r4.w, chains=5, iter=80000, cores=6, seed=123)

m2.r4.w
plot_effects(m2.r4.w,"state")
plot_effects(m2.r4.w,"det")

# check model fit
loo(m2.r4.w)
gofm2.r4.w <- gof(m2.r4.w)
gofm2.r4.w

#Region 4 summer
m2.r4.s <- stan_occu(~micro+tri.s ~logit.use.s+d.lynx.obs.s+year+(1|LOKID),
                     data=umf.r4.s, chains=5, iter=80000, cores=6, seed=123)

m2.r4.s
plot_effects(m2.r4.s,"state")
plot_effects(m2.r4.s,"det")

# check model fit
loo(m2.r4.s)
gofm2.r4.s <- gof(m2.r4.s)
gofm2.r4.s

## Run the models - thrid with independent data without detection covs
#Region 2 winter
m3.r2.w <- stan_occu(~1 ~logit.use.s+d.lynx.obs.s+year+(1|LOKID),
                     data=umf.r2.w, chains=5, iter=80000, cores=6, seed=123)

m3.r2.w
plot_effects(m3.r2.w,"state")

# check model fit
loo(m3.r2.w)
gofm3.r2.w <- gof(m3.r2.w)
gofm3.r2.w

#Region 2 summer
m3.r2.s <- stan_occu(~1 ~logit.use.s+d.lynx.obs.s+year+(1|LOKID),
                     data=umf.r2.s, chains=5, iter=80000, cores=6, seed=123)

m3.r2.s
plot_effects(m3.r2.s,"state")

# check model fit
loo(m3.r2.s)
gofm3.r2.s <- gof(m3.r2.s)
gofm3.r2.s

#Region 4 winter
m3.r4.w <- stan_occu(~1 ~logit.use.s+d.lynx.obs.s+year+(1|LOKID),
                     data=umf.r4.w, chains=5, iter=80000, cores=6, seed=123)

m3.r4.w
plot_effects(m3.r4.w,"state")

# check model fit
loo(m3.r4.w)
gofm3.r4.w <- gof(m3.r4.w)
gofm3.r4.w

#Region 4 summer
m3.r4.s <- stan_occu(~1 ~logit.use.s+d.lynx.obs.s+year+(1|LOKID),
                     data=umf.r4.s, chains=5, iter=80000, cores=6, seed=123)

m3.r4.s
plot_effects(m3.r4.s,"state")

# check model fit
loo(m3.r4.s)
gofm3.r4.s <- gof(m3.r4.s)
gofm3.r4.s
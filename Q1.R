
# QUESTION 1
install.packages("openxlsx")
library(openxlsx)
A_data <- read.xlsx("A.xlsx")
head(A_data)
B_data <- read.xlsx ("B.xlsx")
head(B_data)
P_data <- read.xlsx("P.xlsx")
head(P_data)
south <- read.xlsx("SouthEast.xlsx")
healthdata <- read.csv("region_z.csv")

# A data
table(A_data$Belief)
A_dataBelief<-factor(A_data$Belief,
                     levels = c("N", "Y"))
#original coding was AdataBelief... changed it to A_data$Belief. Not sure if this is correct. 

#needed to convert PH and MH to factors for regression
A_dataPH<-factor(A_data$PH,
                     levels = c("N", "Y"))
A_dataMH<-factor(A_data$MH,
                     levels = c("N", "Y"))


model_A <- glm(formula = A_dataBelief ~ A_dataPH + A_dataMH,
               family = binomial(link = "logit"),
               data = A_data)
#changed in glm the names so that we had factors. E.g. Belief was changed to A_dataBelief. 
summary(model_A)
exp(coef(model_A))
# PHY = 0.703, MHY = 0.5386 (R U Ready Team got same output values)
exp(confint(model_A))
# Participants with ongoing physical health issues had lower odds of 
# believing their condition would worsen (OR = 0.70)
# as did those with ongoing mental health issues (OR = 0.54), 
# after adjusting for the other health condition.
# Statistical significance must be assessed before drawing conclusions about these associations.

# B data
B_dataBelief<-factor(B_data$Belief,
                     levels = c("N", "Y")) #Had to change the name again to B_data$Belief

#had to add factors for PH and MH in B dataset
B_dataPH<-factor(B_data$PH,
                     levels = c("N", "Y")) 
B_dataMH<-factor(B_data$MH,
                     levels = c("N", "Y"))
#had to change names to factor names 
glm(formula = B_dataBelief ~ B_dataPH + B_dataMH,
    family = binomial(link = "logit"),
    data = B_data)


# P data
P_dataBelief<-factor(P_data$Belief,
                     levels = c("N", "Y"))
P_dataMH<-factor(P_data$MH,
                     levels = c("N", "Y"))
P_dataPH<-factor(P_data$PH,
                     levels = c("No", "Yes")) #had to change Y+N to "yes" and "no"
glm(formula = P_dataBelief ~ P_dataPH + P_dataMH,
    family = binomial(link = "logit"),
    data = P_data) #had to change names for factor names 

# South Data
southBelief<-factor(south$Belief,
                    levels = c("N", "Y"))

#having to add more factor coding: 
southPH<-factor(south$Physical,
                    levels = c("NO", "YES"))
southMH<-factor(south$Mental,
                    levels = c("N", "Y"))

glm(formula = southBelief ~ southPH + southMH,
    family = binomial(link = "logit"),
    data = south) #had to edit names. 

# health data
healthdataBelief<-factor(healthdata$Belief,
                         levels = c("N", "Y"))

#need to make belief, physical, and mental factors for the healthdataBelief
healthPH<-factor(healthdata$Physical,
                levels = c("No", "Yes"))
healthBelief <-factor(healthdata$Belief,
                             levels = c("No", "Yes"))
healthMH<-factor(healthdata$Mental,
                levels = c("No", "Yes"))

glm(formula = healthBelief ~ healthPH + healthMH,
    family = binomial(link = "logit"),
    data = healthdata)
head(healthdata) #why here and note before? 

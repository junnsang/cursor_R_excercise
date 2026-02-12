# iris 데이터를 data/raw/ 에 저장 (한 번만 실행)
dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
write.csv(iris, "data/raw/iris.csv", row.names = FALSE)
install.packages("moonBook")
install.packages("survminer", repos = "https://cloud.r-project.org")
install.packages("survminer", repos = "https://cran.asia/")
install.packages("survival")
library(survival)
library(moonBook)
library(survminer)
iris
plot(iris$Sepal.Length, iris$Sepal.Width)

source("scripts/00_set_cran_global.R")
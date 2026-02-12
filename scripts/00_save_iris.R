# iris 데이터를 data/raw/ 에 저장 (한 번만 실행)
dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
write.csv(iris, "data/raw/iris.csv", row.names = FALSE)
message("Saved: data/raw/iris.csv (", nrow(iris), " rows)")
# ------------------------------------------------------------------------------
# Iris 데이터 탐색(EDA) 및 회귀 분석
# - 목표: Petal.Length를 Sepal 변수·Species로 예측
# ------------------------------------------------------------------------------

suppressPackageStartupMessages({
  library(tidyverse)
  library(here)
})

# 1. 데이터 로드 (raw 있으면 CSV, 없으면 내장 iris)
path_iris <- here("data", "raw", "iris.csv")
if (file.exists(path_iris)) {
  iris_df <- read_csv(path_iris, show_col_types = FALSE)
} else {
  iris_df <- as_tibble(iris)
}

# 2. EDA: 종별 요약
cat("--- 종(Species)별 요약 ---\n")
iris_df %>%
  group_by(Species) %>%
  summarise(
    n = n(),
    Sepal.Length_mean = mean(Sepal.Length),
    Petal.Length_mean = mean(Petal.Length),
    .groups = "drop"
  ) %>%
  print()

# 3. 회귀 모델: Petal.Length ~ Sepal.Length + Sepal.Width + Species
fit <- lm(Petal.Length ~ Sepal.Length + Sepal.Width + Species, data = iris_df)
cat("\n--- 회귀 결과 (summary) ---\n")
print(summary(fit))

# 4. 계수 테이블 저장
coef_tbl <- as_tibble(summary(fit)$coefficients, rownames = "term")
dir.create(here("reports"), showWarnings = FALSE, recursive = TRUE)
write_csv(coef_tbl, here("reports", "iris_regression_coefs.csv"))
cat("\n저장: reports/iris_regression_coefs.csv\n")

# 5. 잔차 vs fitted 플롯
p <- ggplot(fit, aes(.fitted, .resid)) +
  geom_point(alpha = 0.7) +
  geom_hline(yintercept = 0, linetype = 2, color = "gray50") +
  labs(
    title = "Iris 회귀: 잔차 vs fitted",
    x = "Fitted values",
    y = "Residuals"
  ) +
  theme_minimal(base_size = 12)

ggsave(
  here("reports", "iris_residual_plot.png"),
  plot = p,
  width = 6,
  height = 4,
  dpi = 150
)
cat("저장: reports/iris_residual_plot.png\n")

# 6. 예측 vs 실제 시각화
iris_df %>%
  mutate(pred = predict(fit)) %>%
  ggplot(aes(Petal.Length, pred, color = Species)) +
  geom_point(alpha = 0.8) +
  geom_abline(slope = 1, intercept = 0, linetype = 2, color = "gray40") +
  labs(
    title = "Iris 회귀: 실제 vs 예측",
    x = "Actual Petal.Length",
    y = "Predicted Petal.Length"
  ) +
  theme_minimal(base_size = 12)

ggsave(
  here("reports", "iris_actual_vs_pred.png"),
  width = 6,
  height = 4,
  dpi = 150
)
cat("저장: reports/iris_actual_vs_pred.png\n")

cat("\n[완료] 03_iris_regression.R\n")

# Run from the repository root with Rscript tests/model_checks.R.
source("analysis/model_helpers.R")

# A constant bias preserves correlation but can make predictive R² negative.
scores <- score_bmi(observed = 1:3, predicted = 11:13)
stopifnot(scores$RMSE == 10, scores$MAE == 10, scores$R2 == -149)
constant <- score_bmi(observed = c(20, 20), predicted = c(21, 19))
stopifnot(constant$RMSE == 1, is.na(constant$R2))
stopifnot(inherits(try(score_bmi(numeric(), numeric()), silent = TRUE), "try-error"))

# A renamed height column or a newly added target copy must never enter the model.
raw <- as.data.frame(as.list(setNames(rep(1, length(predictors)), predictors)))
raw$Gender <- "Female"
raw$Difficulty.Level <- "Beginner"
raw$BMI <- raw$BMI_copy <- 24
raw$Height <- 1.8
raw$Weight..kg. <- 78
raw$Calories <- 2000
selected <- prepare_bmi_data(raw)
stopifnot(
  selected$BMI == 24, selected$Fat_Percentage == 1,
  !any(c("BMI_copy", "Height", "Weight..kg.", "Calories") %in% names(selected))
)
raw$Gender <- "unknown"
stopifnot(inherits(try(prepare_bmi_data(raw), silent = TRUE), "try-error"))
message("BMI checks passed.")

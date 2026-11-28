# Names produced by read.csv() for the reviewed Life Style Data predictors.
predictors <- c(
  "Age", "Gender", "Max_BPM", "Avg_BPM", "Resting_BPM", "Session_Duration..hours.",
  "Calories_Burned", "Workout_Type", "Fat_Percentage", "Water_Intake..liters.",
  "Workout_Frequency..days.week.", "Experience_Level", "Daily.meals.frequency",
  "Physical.exercise", "Carbs", "Proteins", "Fats", "meal_type", "diet_type",
  "sugar_g", "sodium_mg", "cholesterol_mg", "serving_size_g", "cooking_method",
  "prep_time_min", "cook_time_min", "rating", "Sets", "Reps",
  "Burns.Calories..per.30.min.", "Difficulty.Level", "Body.Part", "Type.of.Muscle"
)

prepare_bmi_data <- function(raw) {
  fields <- c("BMI", predictors)
  missing <- setdiff(fields, names(raw))
  if (length(missing)) {
    stop("Missing source columns: ", paste(missing, collapse = ", "))
  }

  data <- raw[fields]
  # These codes preserve the two recorded categories and the ordered difficulty scale.
  data$Gender <- match(data$Gender, c("Female", "Male")) - 1L
  data$Difficulty.Level <- match(data$Difficulty.Level,
                                 c("Beginner", "Intermediate", "Advanced")) - 1L
  if (anyNA(data)) {
    stop("Missing model values or unrecognized Gender / Difficulty Level in the CSV.")
  }
  data
}

score_bmi <- function(observed, predicted) {
  stopifnot(length(observed) > 0, length(observed) == length(predicted),
            all(is.finite(observed)), all(is.finite(predicted)))
  errors <- observed - predicted
  total_ss <- sum((observed - mean(observed))^2)
  data.frame(
    RMSE = sqrt(mean(errors^2)),
    MAE = mean(abs(errors)),
    R2 = if (total_ss > 0) 1 - sum(errors^2) / total_ss else NA_real_
  )
}

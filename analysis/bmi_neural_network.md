Predicting BMI without height or weight
================
Fei Qi

This is my contribution to Research Question 3 of the AMS 597
Statistical Computing team project at Stony Brook University. I tested
how closely a neural network could estimate BMI from demographic,
exercise, dietary and body-composition measurements. A linear regression
using body-fat percentage alone provides a point of comparison.

## Data and training split

The source CSV contains height and weight, which determine BMI, and a
calculated copy called `BMI_calc`. The model uses an explicit list of 33
reviewed predictors. This excludes all three fields, weight-derived
features such as `lean_mass_kg` and `protein_per_kg`, and the dietary
`Calories` field flagged as a possible proxy in the course analysis.
Exercise calories burned is a separate field.

Of the 20,000 rows, the BMI-stratified split assigned 16,001 to training
and 3,999 to the held-out test set. Both models use the same random
sample of 2,000 training rows to keep the cross-validation run
practical. The exploratory plots use the training partition.

## What the training data show

BMI distributions overlap across dietary categories. Body-fat percentage
has a much stronger relationship with BMI. The smooth curve summarizes
that relationship. The vertical stack at 35% shows where recorded
body-fat values reach their ceiling.

<img src="../docs/images/bmi_by_diet_type-1.png" alt="Boxplots of BMI overlap across the six diet categories."  />

<img src="../docs/images/fat_percentage_vs_bmi-1.png" alt="Training observations show a positive relationship between body-fat percentage and BMI."  />

## Fit and tune the models

The encoder learns category levels from the 2,000 fitting rows. Within
each of five cross-validation folds, `caret` filters near-zero-variance
predictors and estimates centering and scaling from that fold’s training
rows. It selects the hidden-layer size and weight decay with the lowest
mean validation RMSE, then refits on the full fitting sample.

The selected network has **3 hidden units** and **weight decay 0.1**.

## Held-out performance

|                                 | RMSE |  MAE |    R² |
|:--------------------------------|-----:|-----:|------:|
| Neural network                  | 2.92 | 2.29 | 0.809 |
| Body-fat-only linear regression | 2.92 | 2.19 | 0.808 |

RMSE and MAE are in BMI units (kg/m²). MAE is the average absolute
prediction error. Test R² is one minus the ratio of squared prediction
error to the sum of squared deviations from the observed test mean. Both
models use the same test rows.

<img src="../docs/images/predicted_vs_actual_bmi-1.png" alt="Predicted BMI against observed BMI on the test set. The dashed diagonal marks exact agreement."  />

## What the network used

The importance ranking summarizes the fitted network weights. It
measures relative contribution within this model. Causal effects cannot
be inferred from these scores.

<img src="../docs/images/importance-1.png" alt="Body-fat percentage ranks highest among the network inputs, followed by proteins and carbohydrates."  />

<img src="../docs/images/neural_network_architecture-1.png" alt="Fitted connections from the encoded inputs to three hidden units and one BMI output."  />

## Interpretation and limits

Both models have similar RMSE. The linear model has the lower MAE on
this split. The network tends to underestimate BMI toward the upper end
of the observed range. Its performance assumes that body-fat percentage
is available at prediction time. The dataset does not establish how well
either model would transfer to another population or whether body-fat
percentage was measured independently of BMI. The held-out results
describe an academic exercise on one dataset.

## Reproduction environment

| Software       | Version |
|:---------------|:--------|
| R              | 4.6.0   |
| Pandoc         | 3.8.3   |
| caret          | 7.0.1   |
| nnet           | 7.3.20  |
| ggplot2        | 4.0.3   |
| mgcv           | 1.9.4   |
| NeuralNetTools | 1.5.3   |
| knitr          | 1.51    |
| rmarkdown      | 2.31    |

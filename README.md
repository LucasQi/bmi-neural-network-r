# Predicting BMI without height or weight

How closely can a neural network estimate body mass index (BMI) when height and
weight are unavailable? For my part of a four-person AMS 597 Statistical Computing
project at Stony Brook University, I trained a neural network in R and compared
its predictions with a linear regression using body-fat percentage alone.

![Observed versus predicted BMI on the held-out test set, with the network's error and R²](docs/images/predicted_vs_actual_bmi-1.png)

The dashed line marks an exact prediction. The network's average absolute error
was **2.29 BMI units**. A linear regression using body-fat percentage alone
averaged **2.19** on the same rows. The network tended to underestimate BMI
at the upper end of the observed range.

**[Read the analysis and compare both models](analysis/bmi_neural_network.md)** ·
[View the R code](analysis/bmi_neural_network.Rmd) ·
[Read the original team report (PDF)](docs/AMS597%20Lifestyle%20Dataset%20Analysis.pdf)

## How the comparison works

- The dataset has 20,000 rows. A BMI-stratified split reserves 3,999 rows for testing.
  Both models fit the same random sample of 2,000 training rows.
- The network uses 33 reviewed predictors. Height, weight, derived BMI and weight
  measures, and the dietary calorie field flagged as a possible proxy are excluded.
- Five-fold cross-validation selects the hidden-layer size and weight decay by RMSE.
  The report gives held-out RMSE, MAE and predictive R² for both models.
- The results describe one split of this dataset. The source does not establish how
  body-fat percentage was obtained. Performance in other populations is untested.

## Reproduce the results

You need R and Pandoc. The reference run used R 4.6.0 and Pandoc 3.8.3.
RStudio includes Pandoc and can also knit the notebook interactively.

1. Clone the project and enter its directory.

   ```sh
   git clone https://github.com/LucasQi/bmi-neural-network-r.git
   cd bmi-neural-network-r
   ```

2. Install the R packages once.

   ```sh
   Rscript -e "install.packages(c('caret', 'nnet', 'ggplot2', 'mgcv', 'NeuralNetTools', 'knitr', 'rmarkdown', 'digest'), repos='https://cloud.r-project.org')"
   ```

3. Download the public CSV, verify its checksum and render the report.

   ```sh
   Rscript scripts/fetch_data.R
   Rscript -e "rmarkdown::render('analysis/bmi_neural_network.Rmd', output_format='github_document')"
   ```

Open `analysis/bmi_neural_network.md` for the results. To build a local HTML
version with expandable code, run `Rscript -e "rmarkdown::render('analysis/bmi_neural_network.Rmd')"`.
The metric and predictor checks run with `Rscript tests/model_checks.R`.

The analysis uses Jockeroika's *Life Style Data*. The download script retrieves
a pinned public copy and verifies it against the course CSV. [Dataset details](data/readme.txt)

# Modeling the S\&P 500 Index Price Based on U.S. Economic Indicators

## Project Overview

This undergraduate research project investigates the relationship
between U.S. macroeconomic indicators and the S\&P 500 Index using
multiple linear regression and statistical analysis in R.

The study was conducted as part of Case Study I of the BSc (Hons)
in Financial Mathematics and Industrial Statistics at the
University of Ruhuna.

## Objectives

* Investigate the relationship between macroeconomic indicators
and the S\&P 500 Index.
* Develop a multiple linear regression model.
* Identify significant economic predictors.
* Evaluate model performance and regression assumptions.

## Dataset

* Study period: 1993–2023
* Number of observations: 364
* Data sources: FRED and Kaggle
* Response variable: S\&P 500 Index Price

### Economic Indicators

* Industrial Production
* Producer Price Index (PPI)
* Consumer Price Index (CPI)
* Federal Funds Effective Rate
* Personal Income
* Consumer Sentiment
* Unemployment Rate
* Gross Domestic Product (GDP)

## Tools and Technologies

* R
* RStudio
* Microsoft Excel
* ggplot2
* car
* lmtest
* corrplot
* olsrr

## Methodology

1. Data preparation and descriptive statistics
2. Exploratory data analysis
3. Correlation analysis
4. Multiple linear regression
5. Multicollinearity assessment using VIF
6. Variable selection and model comparison
7. Regression diagnostics and hypothesis testing

## Key Findings

The final regression model explained approximately 89.12%
of the observed variation in the S\&P 500 Index.

The final model included five economic indicators:

* Industrial Production
* Producer Price Index
* Personal Income
* Unemployment Rate
* Consumer Price Index

Despite the high R-squared value, regression diagnostics
identified autocorrelation and heteroscedasticity, highlighting
the limitations of traditional linear regression for
financial time-series modeling.

## Repository Structure

\- Data/ - Research dataset

\- Research/ - Research report, presentation and published abstract

\- Script/ - R statistical analysis codePublication and Presentation



## Publication and Presentation

\- Event: Mini Symposium 2026, University of Ruhuna

\- Date: 14 January 2026

\- Publication: Symposium Proceedings

\- Role: First Author and Oral Presenter

## Acknowledgments

This project was completed as a group research study under
the supervision of Dr. K. D. Prasangika, Department of
Mathematics, University of Ruhuna.

## Disclaimer

This project was conducted for academic and educational
purposes. The regression model is not intended to provide
investment recommendations or reliable market forecasts.


# A Multiple Linear Regression Analysis of College Enrollment in Chicago Public Schools

## Overview

This individual academic project examines factors associated with college enrollment across Chicago Public Schools in 2011-2012. The original dataset contains 555 schools; regression analysis includes 74 high schools with complete observations. Predictors include attendance, misconduct, college eligibility, graduation progress, test performance, and probation status.

## Methodology

Implemented in R, the analysis uses descriptive statistics, multiple linear regression, variance inflation factors, and regression diagnostics. Box-Cox analysis guided a subsequent logarithmic transformation of the response. Missing values were removed before model fitting, and backward AIC selection identified the final predictors.

## Key Findings

- The initial transformed model explained approximately **21.92%** of variation in log-transformed college enrollment.
- Backward selection identified misconduct rate, college eligibility, and freshman on-track rate as the final predictors. The final model explained approximately **18.5%** of the variation in log-transformed college enrollment.
- One additional misconduct incident per 100 students was associated with approximately **1.20% lower** predicted enrollment.
- A one-percentage-point increase in college eligibility was associated with approximately **1.15% higher** predicted enrollment.
- A one-percentage-point increase in freshman on-track rate was associated with approximately **1.74% lower** predicted enrollment.
- The results describe observed school-level associations and do not establish causality.

## Project Files

- [R analysis](College_Enrollment_Analysis_Code.R)
- [CPS school dataset](CPS_ES-HS_ProgressReport_2011-2012.csv)
- [Final project report](College_Enrollment_Analysis_Report.pdf.pdf)

## How to Run

Open `College_Enrollment_Analysis_Code.R` in RStudio, keep the CSV in the project directory, install `psych`, `car`, and `MASS`, then run the script.

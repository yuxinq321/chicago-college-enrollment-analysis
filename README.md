# Multiple Linear Regression Analysis of Chicago Public School College Enrollment

## Overview

This collaborative academic project examines factors associated with college enrollment across 555 Chicago Public Schools for the 2011-2012 school year. Predictors include attendance, misconduct, college eligibility, graduation progress, test performance, and probation status.

## Methodology

Implemented in R, the analysis uses descriptive statistics, multiple linear regression, variance inflation factors, regression diagnostics, and Box-Cox response transformation. Missing values were removed before model fitting. Backward AIC selection identified the final predictors.

## Key Findings

- The initial transformed model explained approximately **21.92%** of variation in log-transformed college enrollment.
- Backward selection identified misconduct rate, college eligibility, and freshman on-track rate as the final predictors. The model had an **AIC of -74.44** and explained approximately **18.5%** of the variation.
- One additional misconduct incident per 100 students was associated with approximately **1.20% lower** predicted enrollment.
- A one-point increase in college eligibility was associated with approximately **1.15% higher** predicted enrollment.
- A one-point increase in freshman on-track rate was associated with approximately **1.74% lower** predicted enrollment.
- The results describe observed school-level associations and do not establish causality.

## Project Files

- [R analysis](College_Enrollment_Analysis_Code.R.R)
- [CPS school dataset](CPS_ES-HS_ProgressReport_2011-2012.csv)
- [Final project report](College_Enrollment_Analysis_Report.pdf.pdf)

## How to Run

Open `College_Enrollment_Analysis_Code.R.R` in RStudio, keep the CSV in the project directory, install `psych`, `car`, and `MASS`, then run the script.

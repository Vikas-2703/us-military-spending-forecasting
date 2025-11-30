# US Military Spending Time Series Forecasting (1960–2020)

This project performs a full time series analysis and forecasting of **United States military (defence) spending** using annual data from **1960 to 2020**. The goal is to model historical dynamics of the defence budget and forecast spending for the next 10 years using **ARIMA models in R**.

---

## 📊 Problem Overview

Forecasting defence budgets plays a critical role in **policy planning, budgeting, and resource allocation**.  
Using historical data on US defence spending, this project:

- Explores long-term trends  
- Tests for stationarity  
- Transforms the series  
- Fits and compares ARIMA models  
- Generates 10-year forecasts  
- Interprets results in a policy context  

The central question:

> **What are the most accurate forecasts for the US defence budget for the next decade?**

---

## 🗂 Project Structure

```text
us-military-spending-forecasting/
│
├── data/
│   └── MilitarySpending.csv
│
├── notebooks/
│   └── us_military_spending_timeseries.Rmd
│
├── src/
│   └── modelling.R
│
├── requirements.txt
└── README.md
```

Dataset source: Kaggle – *US Military Spending 1960–2020* (or similar public dataset).

---

## 📁 Dataset Description

**File:** `data/MilitarySpending.csv`  
**Rows:** 61 years (1960–2020)  
**Columns (example):**
- `Year` – calendar year  
- `DefenseBudget` – defence budget in billions of USD  
- `GDP` – (optional) gross domestic product  
- `Population` – (optional) population size  

Main series used for forecasting: **DefenseBudget**.

---

## 🧪 Methodology

### 1️⃣ Load & Convert to Time Series

The defence budget is converted to a yearly `ts` object:

```r
military_ts <- ts(
  military$DefenseBudget,
  start = 1960,
  end   = 2020,
  frequency = 1
)
```

### 2️⃣ Exploratory Analysis

- Time series plot  
- ACF/PACF of original series  
- Visual inspection of trend and structural changes  

### 3️⃣ Stationarity Testing

Performed using:

- Augmented Dickey–Fuller (ADF) Test  
- Phillips–Perron (PP) Test  
- KPSS Test  

Since the original series is **non-stationary**, a **first difference** is applied before modelling.

### 4️⃣ ARIMA Model Identification

Based on ACF/PACF of the differenced series, several ARIMA models are considered:

- ARIMA(1,1,0)  
- ARIMA(0,1,1)  
- ARIMA(1,1,1)  
- Higher-order alternatives (e.g. ARIMA(0,1,2), ARIMA(1,1,2), ARIMA(1,1,3), ARIMA(5,1,4))

### 5️⃣ Model Comparison

Models are fitted and compared using:

- **AIC / BIC** for model fit  
- **RMSE, MAE, MAPE** for forecast accuracy (via `accuracy()`)  
- Residual diagnostics:
  - Residual plots
  - Shapiro–Wilk test for normality
  - Ljung–Box test for autocorrelation  

The model that provides the best combination of fit and forecast performance is selected.

### 6️⃣ Forecasting (2021–2030)

Using the chosen ARIMA model (e.g. ARIMA(0,1,1)), a **10-year forecast** is produced:

- Point forecasts for each year  
- 80% and 95% prediction intervals  
- Visual plot overlaying historical data and forecast path

---

## 📈 Results Summary

- US defence spending shows a **persistent upward trend** over 1960–2020.  
- There is **no seasonality**, as the data is annual and policy-driven.  
- An ARIMA model (such as ARIMA(0,1,1)) generally provides:
  - Good in-sample fit  
  - Reasonable forecast accuracy  
  - Well-behaved residuals  

The forecasts suggest continued high levels of military expenditure with widening confidence bands as the horizon extends.

---

## 🧠 Tech Stack

### Language

- **R**

### Core Packages

- `readr` – data import  
- `dplyr`, `tidyr` – data wrangling  
- `ggplot2` – visualisation  
- `forecast` – ARIMA modelling & forecasting  
- `TSA` – time series tools  
- `tseries` – statistical tests (ADF, PP)  
- `lmtest` – diagnostic tests  
- `timeSeries` – additional time series utilities  

(See `requirements.txt` for a full list.)

---

## ▶️ How to Run the Project

1. **Clone the repository**

   ```bash
   git clone https://github.com/Vikas-2703/us-military-spending-forecasting.git
   cd us-military-spending-forecasting
   ```

2. **Open in RStudio**

   - Open `notebooks/us_military_spending_timeseries.Rmd`.

3. **Install required packages**

   In R:

   ```r
   install.packages(c(
     "readr", "dplyr", "tidyr", "ggplot2",
     "forecast", "tseries", "TSA", "lmtest", "timeSeries"
   ))
   ```

4. **Ensure the dataset exists**

   - Place your `MilitarySpending.csv` file in the `data/` folder.
   - Adjust column names in the `.Rmd` or `modelling.R` if they differ.

5. **Knit or run interactively**

   - Click **Knit** in RStudio to render the report, or  
   - Run code chunks interactively.

---

## 🔮 Future Enhancements

- Extend to **ARIMAX** using explanatory variables (GDP, conflict indicators, etc.).  
- Compare with **Prophet** or tree-based ML models for forecasting.  
- Build a **Shiny app** to explore different scenarios and model outputs.  
- Automate yearly updates as new data becomes available.

---

## 👤 Author

**Vikas**  
GitHub: https://github.com/Vikas-2703

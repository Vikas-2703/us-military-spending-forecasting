# modelling.R
# Helper functions for US Military Spending Time Series Forecasting
# Author: Vikas

suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(forecast)
  library(tseries)
  library(TSA)
  library(lmtest)
})

# Load military spending data as a time series
load_military_ts <- function(path = "data/MilitarySpending.csv") {
  military <- read_csv(path, show_col_types = FALSE)

  if (!all(c("Year", "DefenseBudget") %in% names(military))) {
    stop("CSV must contain 'Year' and 'DefenseBudget' columns.")
  }

  military <- military %>% arrange(Year)

  ts(
    military$DefenseBudget,
    start = min(military$Year),
    end   = max(military$Year),
    frequency = 1
  )
}

# Run stationarity tests on a time series
run_stationarity_tests <- function(x) {
  list(
    adf  = adf.test(x),
    pp   = PP.test(x),
    kpss = kpss.test(x, null = "Level")
  )
}

# Fit a set of candidate ARIMA models
fit_candidate_models <- function(x) {
  list(
    ARIMA110 = Arima(x, order = c(1, 1, 0)),
    ARIMA011 = Arima(x, order = c(0, 1, 1)),
    ARIMA111 = Arima(x, order = c(1, 1, 1)),
    ARIMA012 = Arima(x, order = c(0, 1, 2)),
    ARIMA013 = Arima(x, order = c(0, 1, 3)),
    ARIMA112 = Arima(x, order = c(1, 1, 2)),
    ARIMA113 = Arima(x, order = c(1, 1, 3)),
    ARIMA114 = Arima(x, order = c(1, 1, 4)),
    ARIMA514 = Arima(x, order = c(5, 1, 4))
  )
}

# Summarise AIC and BIC for each model
summarise_aic_bic <- function(models) {
  data.frame(
    Model = names(models),
    AIC   = sapply(models, AIC),
    BIC   = sapply(models, BIC),
    row.names = NULL
  ) %>%
    arrange(AIC)
}

# Residual diagnostics for a fitted ARIMA model
diagnose_residuals <- function(model) {
  res <- residuals(model)
  list(
    shapiro   = shapiro.test(res),
    ljung_box = Box.test(res, lag = 10, type = "Ljung-Box")
  )
}

# Forecast defence spending for the next h years
forecast_spending <- function(model, h = 10) {
  forecast::forecast(model, h = h)
}

# Example usage (from R console):
# ts_data   <- load_military_ts("data/MilitarySpending.csv")
# tests     <- run_stationarity_tests(ts_data)
# models    <- fit_candidate_models(ts_data)
# aic_table <- summarise_aic_bic(models)
# best_mod  <- models[["ARIMA011"]]  # choose based on criteria
# diag_res  <- diagnose_residuals(best_mod)
# fc        <- forecast_spending(best_mod, h = 10)

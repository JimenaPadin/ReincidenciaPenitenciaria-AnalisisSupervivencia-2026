# 06_parametricos.R --------------------------------------------------------
# Modelos paramétricos de supervivencia y comparación con Cox.

source("R/00_setup.R", encoding = "UTF-8")

formula_par <- Surv(week, arrest) ~ fin + age + race + wexp + mar + paro + prio

# Ajuste con varias distribuciones y comparación por AIC ----
dists <- c("exponential", "weibull", "lognormal", "loglogistic")
ajustes <- lapply(dists, function(d) survreg(formula_par, data = Rossi, dist = d))
names(ajustes) <- dists

tabla_aic <- data.frame(
  distribucion = dists,
  logLik = round(sapply(ajustes, function(m) as.numeric(logLik(m))), 2),
  AIC = round(sapply(ajustes, AIC), 2),
  row.names = NULL
)
print(tabla_aic)
write.csv(tabla_aic, "resultados/tablas/tabla_aic.csv", row.names = FALSE)

# Weibull vs Cox ----
# En la parametrización AFT de survreg, HR = exp(-coef / escala).
weib <- ajustes[["weibull"]]
cox_full <- coxph(formula_cox, data = Rossi)
vars <- names(coef(cox_full))

comparacion <- data.frame(
  variable = vars,
  HR_cox = round(exp(coef(cox_full)), 3),
  HR_weibull = round(exp(-coef(weib)[vars] / weib$scale), 3),
  row.names = NULL
)
print(comparacion)
write.csv(comparacion, "resultados/tablas/tabla_comparacion_cox_weibull.csv",
          row.names = FALSE)

# Weibull sin covariables sobre la curva de Kaplan-Meier ----
km_global <- survfit(Surv(week, arrest) ~ 1, data = Rossi)
w0 <- survreg(Surv(week, arrest) ~ 1, data = Rossi, dist = "weibull")
p <- seq(0.01, 0.99, by = 0.01)
t_w <- predict(w0, type = "quantile", p = p, newdata = data.frame(1))[1, ]

guardar_png("weibull_vs_km.png", {
  par(oma = c(2, 0, 3, 0))
  plot(km_global, conf.int = TRUE, xlim = c(0, 52),
       xlab = "Semanas desde la liberación",
       ylab = "Probabilidad de no reincidir")
  lines(t_w, 1 - p, col = "red", lwd = 2)
  legend("bottomleft", legend = c("Kaplan-Meier", "Weibull"),
         col = c("black", "red"), lwd = c(1, 2), bty = "n")
  titulo_fuente("Ajuste Weibull frente a Kaplan-Meier")
}, 1000, 700)

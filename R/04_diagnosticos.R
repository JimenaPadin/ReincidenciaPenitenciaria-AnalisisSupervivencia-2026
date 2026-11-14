# 04_diagnosticos.R --------------------------------------------------------
# Diagnóstico del modelo de Cox: riesgos proporcionales, forma funcional,
# valores atípicos y observaciones influyentes.

source("R/00_setup.R", encoding = "UTF-8")

cox_full <- coxph(formula_cox, data = Rossi)
nombres <- names(coef(cox_full))

# 1. Supuesto de riesgos proporcionales (residuos de Schoenfeld) ----
zph <- cox.zph(cox_full)
print(zph)
tabla_zph <- data.frame(variable = rownames(zph$table),
                        round(zph$table, 3), row.names = NULL)
write.csv(tabla_zph, "resultados/tablas/tabla_zph.csv", row.names = FALSE)

guardar_png("diag_schoenfeld.png", {
  par(mfrow = c(3, 3), oma = c(2, 0, 3, 0))
  for (j in seq_along(nombres)) plot(zph[j], main = nombres[j])
  titulo_fuente("Residuos de Schoenfeld escalados en el tiempo")
}, 1300, 1100)

# 2. Forma funcional de las covariables continuas (residuos martingala) ----
res_mart <- residuals(cox_full, type = "martingale")

guardar_png("diag_martingala.png", {
  par(mfrow = c(1, 2), oma = c(2, 0, 3, 0))
  for (v in c("age", "prio")) {
    plot(Rossi[[v]], res_mart, xlab = v, ylab = "Residuo martingala",
         main = v, pch = 20, col = "grey50")
    lines(lowess(Rossi[[v]], res_mart), col = "red", lwd = 2)
    abline(h = 0, lty = 2)
  }
  titulo_fuente("Residuos martingala frente a covariables continuas")
}, 1200, 650)

# 3. Residuos deviance (valores atípicos) ----
res_dev <- residuals(cox_full, type = "deviance")
lp <- predict(cox_full, type = "lp")

guardar_png("diag_deviance.png", {
  par(oma = c(2, 0, 3, 0))
  plot(lp, res_dev, xlab = "Predictor lineal", ylab = "Residuo deviance",
       pch = 20, col = "grey40")
  abline(h = 0, lty = 2)
  titulo_fuente("Residuos deviance frente al predictor lineal")
}, 900, 650)

# 4. Observaciones influyentes (dfbeta) ----
dfb <- residuals(cox_full, type = "dfbeta")

guardar_png("diag_dfbeta.png", {
  par(mfrow = c(3, 3), oma = c(2, 0, 3, 0))
  for (j in seq_along(nombres)) {
    plot(dfb[, j], ylab = "dfbeta", xlab = "Observación", main = nombres[j],
         pch = 20, col = "grey40")
    abline(h = 0, lty = 2)
  }
  titulo_fuente("Influencia de cada observación sobre los coeficientes (dfbeta)")
}, 1300, 1100)

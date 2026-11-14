# 03_cox.R -----------------------------------------------------------------
# Modelo de riesgos proporcionales de Cox con covariables fijas.

source("R/00_setup.R", encoding = "UTF-8")

cox_full <- coxph(formula_cox, data = Rossi)
print(summary(cox_full))

tabla_hr <- extraer_hr(cox_full)
print(tabla_hr)
write.csv(tabla_hr, "resultados/tablas/tabla_hr_cox.csv", row.names = FALSE)

# Ajuste global ----
s <- summary(cox_full)
tabla_ajuste <- data.frame(
  n = s$n, eventos = s$nevent,
  concordancia = round(s$concordance[1], 3),
  LR_chi2 = round(s$logtest[["test"]], 2),
  LR_gl = s$logtest[["df"]],
  LR_p = signif(s$logtest[["pvalue"]], 3)
)
print(tabla_ajuste)
write.csv(tabla_ajuste, "resultados/tablas/tabla_ajuste_cox.csv", row.names = FALSE)

# Selección de variables por AIC (opcional) ----
cox_step <- step(cox_full, trace = 0)
cat("Modelo seleccionado por AIC:\n")
print(formula(cox_step))
tryCatch(print(anova(cox_step, cox_full)),
         error = function(e) message("No se pudo comparar los modelos: ", conditionMessage(e)))

# Gráfico de razones de riesgo ----
g <- ggforest(cox_full, data = Rossi,
              main = "Razones de riesgo (hazard ratios) del modelo de Cox") +
  labs(caption = fuente)
ggsave("resultados/figuras/forest_cox.png", g, width = 9, height = 5, dpi = 150)

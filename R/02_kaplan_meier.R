# 02_kaplan_meier.R --------------------------------------------------------
# Estimador de Kaplan-Meier, curvas por grupos y test log-rank.

source("R/00_setup.R", encoding = "UTF-8")

# Curva global ----
km_global <- survfit(Surv(week, arrest) ~ 1, data = Rossi)
print(km_global)
# Si la mediana sale NA es porque la curva no baja de 0.5 dentro del seguimiento:
# en ese caso se reporta la supervivencia a tiempos fijos (tabla de abajo).

res <- summary(km_global, times = c(13, 26, 39, 52))
tabla_km <- data.frame(semana = res$time, en_riesgo = res$n.risk,
                       supervivencia = round(res$surv, 3),
                       IC95_inf = round(res$lower, 3),
                       IC95_sup = round(res$upper, 3))
print(tabla_km)
write.csv(tabla_km, "resultados/tablas/tabla_supervivencia_km.csv", row.names = FALSE)

g <- ggsurvplot(km_global, data = Rossi, conf.int = TRUE, risk.table = TRUE,
                title = "Curva de Kaplan-Meier: tiempo hasta nuevo arresto",
                xlab = "Semanas desde la liberación",
                ylab = "Probabilidad de no reincidir",
                legend = "none")
g$plot <- g$plot + labs(caption = fuente)
guardar_png("km_global.png", print(g), 1000, 800)

# Curvas por grupo + log-rank ----
vars_estrato <- c("fin", "race", "wexp", "mar", "paro")

logrank <- lapply(vars_estrato, function(v) {
  f <- as.formula(paste("Surv(week, arrest) ~", v))
  ajuste <- surv_fit(f, data = Rossi)
  lr <- survdiff(f, data = Rossi)
  gl <- length(lr$n) - 1

  g <- ggsurvplot(ajuste, data = Rossi, conf.int = TRUE, risk.table = TRUE,
                  pval = TRUE, legend.labs = levels(Rossi[[v]]),
                  legend.title = v,
                  title = paste("Curvas de Kaplan-Meier según", v),
                  xlab = "Semanas desde la liberación",
                  ylab = "Probabilidad de no reincidir")
  g$plot <- g$plot + labs(caption = fuente)
  guardar_png(paste0("km_", v, ".png"), print(g), 1000, 800)

  data.frame(variable = v, chi2 = round(lr$chisq, 3), gl = gl,
             p = signif(1 - pchisq(lr$chisq, gl), 3))
})
tabla_logrank <- do.call(rbind, logrank)
print(tabla_logrank)
write.csv(tabla_logrank, "resultados/tablas/tabla_logrank.csv", row.names = FALSE)

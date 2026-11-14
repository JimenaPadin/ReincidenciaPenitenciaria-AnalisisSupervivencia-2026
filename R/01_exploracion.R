# 01_exploracion.R ---------------------------------------------------------
# Descripción de los datos: censura, covariables y distribución de tiempos.

source("R/00_setup.R", encoding = "UTF-8")

cat("Personas:", nrow(Rossi), "\n")
cat("Reincidentes (evento):", sum(Rossi$arrest == 1), "\n")
cat("Censurados:", sum(Rossi$arrest == 0), "\n")
cat("Seguimiento máximo (semanas):", max(Rossi$week), "\n")

# Covariables categóricas ----
vars_cat <- c("fin", "race", "wexp", "mar", "paro")
tab_cat <- do.call(rbind, lapply(vars_cat, function(v) {
  t <- table(Rossi[[v]])
  data.frame(variable = v, nivel = names(t), n = as.integer(t),
             porcentaje = round(100 * as.integer(t) / nrow(Rossi), 1))
}))

# Covariables numéricas ----
vars_num <- c("age", "prio")
tab_num <- do.call(rbind, lapply(vars_num, function(v) {
  x <- Rossi[[v]]
  data.frame(variable = v, media = round(mean(x), 2), desvio = round(sd(x), 2),
             mediana = median(x), minimo = min(x), maximo = max(x))
}))

print(tab_cat)
print(tab_num)
write.csv(tab_cat, "resultados/tablas/tabla_descriptiva_cat.csv", row.names = FALSE)
write.csv(tab_num, "resultados/tablas/tabla_descriptiva_num.csv", row.names = FALSE)

# Distribución de tiempos de seguimiento ----
g <- ggplot(Rossi, aes(x = week,
                       fill = factor(arrest, levels = c(0, 1),
                                     labels = c("Censurado (sin nuevo arresto)",
                                                "Nuevo arresto")))) +
  geom_histogram(binwidth = 2, color = "white") +
  labs(title = "Distribución del tiempo hasta nuevo arresto o fin del seguimiento",
       x = "Semanas desde la liberación", y = "Cantidad de personas",
       fill = NULL, caption = fuente) +
  theme_minimal() +
  theme(legend.position = "bottom")

ggsave("resultados/figuras/fig_01_distribucion_tiempos.png", g,
       width = 8, height = 5, dpi = 150)

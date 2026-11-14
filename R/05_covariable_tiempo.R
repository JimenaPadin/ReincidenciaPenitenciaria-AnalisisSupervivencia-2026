# 05_covariable_tiempo.R ---------------------------------------------------
# Modelo de Cox con covariable dependiente del tiempo: empleo en la semana
# anterior (emp_lag). Se usa el empleo REZAGADO una semana para evitar que
# el estado laboral posterior al arresto "explique" el propio arresto.

source("R/00_setup.R", encoding = "UTF-8")

# Matriz de empleo semanal (personas x 52 semanas) ----
emp_mat <- sapply(paste0("emp", 1:52), function(cn) as.character(Rossi[[cn]]))

# Formato largo (proceso de conteo): una fila por persona y semana ----
# Las personas con evento/censura en la semana 1 no tienen empleo rezagado
# observable y quedan fuera de este modelo (se informa abajo cuántas son).
filas <- lapply(seq_len(nrow(Rossi)), function(i) {
  n <- Rossi$week[i]
  if (n < 2) return(NULL)
  w <- 2:n
  data.frame(id = i, start = w - 1, stop = w,
             arrest = as.integer(Rossi$arrest[i] == 1 & w == n),
             emp_lag = as.integer(emp_mat[i, w - 1] == "yes"))
})
largo <- do.call(rbind, filas)
largo <- cbind(largo,
               Rossi[largo$id, c("fin", "age", "race", "wexp", "mar", "paro", "prio")])
row.names(largo) <- NULL

cat("Personas excluidas por seguimiento < 2 semanas:", sum(Rossi$week < 2), "\n")
cat("Filas persona-semana:", nrow(largo), "\n")

# Modelo ----
cox_td <- coxph(Surv(start, stop, arrest) ~ fin + age + race + wexp + mar +
                  paro + prio + emp_lag, data = largo)
print(summary(cox_td))

tabla_td <- extraer_hr(cox_td)
print(tabla_td)
write.csv(tabla_td, "resultados/tablas/tabla_hr_tiempo_dep.csv", row.names = FALSE)

# Comparación: ¿cambia el efecto de la ayuda financiera? ----
cox_full <- coxph(formula_cox, data = Rossi)
cat("HR de fin (covariables fijas):     ", round(exp(coef(cox_full)["finyes"]), 3), "\n")
cat("HR de fin (con empleo dependiente):", round(exp(coef(cox_td)["finyes"]), 3), "\n")

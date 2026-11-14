# run_all.R ----------------------------------------------------------------
# Corre todo el análisis en orden. Ejecutar desde la raíz del proyecto:
#   Rscript run_all.R     (o source("run_all.R") dentro de RStudio)

scripts <- c(
  "R/01_exploracion.R",
  "R/02_kaplan_meier.R",
  "R/03_cox.R",
  "R/04_diagnosticos.R",
  "R/05_covariable_tiempo.R",
  "R/06_parametricos.R",
  "R/99_citas.R"
)

for (s in scripts) {
  message(">> ", s)
  source(s, encoding = "UTF-8")
}

message("Listo. Figuras en resultados/figuras, tablas en resultados/tablas.")

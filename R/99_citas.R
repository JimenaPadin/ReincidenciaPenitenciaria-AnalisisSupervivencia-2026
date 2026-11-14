# 99_citas.R ---------------------------------------------------------------
# Citas de los paquetes de R usados. La cita "oficial" es la que devuelve
# citation("paquete"); además se genera informe/paquetes.bib para el informe.

paquetes <- c("survival", "carData", "survminer", "ggplot2", "knitr")

for (p in paquetes) {
  cat("\n=====", p, "=====\n")
  print(citation(p))
}

# Genera el archivo BibTeX (claves tipo R-survival, R-carData, ...)
knitr::write_bib(c("base", paquetes), file = "informe/paquetes.bib")
cat("\nVersión de R:", R.version.string, "\n")

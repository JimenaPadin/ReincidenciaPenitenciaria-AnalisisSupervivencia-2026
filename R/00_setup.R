# 00_setup.R ---------------------------------------------------------------
# Paquetes, datos y objetos compartidos por todos los scripts.
# Ejecutar siempre con el directorio de trabajo en la raíz del proyecto
# (abrir reincidencia-supervivencia.Rproj en RStudio lo garantiza).

paquetes <- c("survival", "carData", "survminer", "ggplot2", "knitr")
faltan <- setdiff(paquetes, rownames(installed.packages()))
if (length(faltan) > 0) install.packages(faltan)
invisible(lapply(paquetes, library, character.only = TRUE))

dir.create("resultados/figuras", recursive = TRUE, showWarnings = FALSE)
dir.create("resultados/tablas",  recursive = TRUE, showWarnings = FALSE)

# Datos: estudio de Rossi et al. (1980), personas liberadas de prisión
data(Rossi, package = "carData")

# Fuente que se coloca en gráficos y tablas
fuente <- "Fuente: elaboración propia con datos de Rossi et al. (1980), paquete carData"

# Modelo base (covariables fijas en el tiempo)
formula_cox <- Surv(week, arrest) ~ fin + age + race + wexp + mar + paro + prio

# Guarda una figura (base R o ggsurvplot) en resultados/figuras
guardar_png <- function(nombre, expr, ancho = 1000, alto = 700) {
  png(file.path("resultados/figuras", nombre),
      width = ancho, height = alto, res = 130)
  on.exit(dev.off())
  expr
}

# Título general y fuente para gráficos de base R con varios paneles
# (usar junto con par(oma = c(2, 0, 3, 0)))
titulo_fuente <- function(titulo) {
  mtext(titulo, side = 3, outer = TRUE, line = 1, font = 2, cex = 1.1)
  mtext(fuente, side = 1, outer = TRUE, line = 0.5, cex = 0.7)
}

# Tabla de razones de riesgo (hazard ratios) a partir de un modelo coxph
extraer_hr <- function(modelo) {
  s <- summary(modelo)
  data.frame(
    variable = rownames(s$conf.int),
    HR       = round(s$conf.int[, "exp(coef)"], 3),
    IC95_inf = round(s$conf.int[, "lower .95"], 3),
    IC95_sup = round(s$conf.int[, "upper .95"], 3),
    p        = signif(s$coefficients[, "Pr(>|z|)"], 3),
    row.names = NULL
  )
}

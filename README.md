# Reincidencia en personas liberadas de prisión: análisis de supervivencia

Trabajo final de la materia **Análisis de Supervivencia** (licenciatura). Metodología basada en Moore (2016), *Applied Survival Analysis Using R*.

Se analiza el tiempo hasta un nuevo arresto en el conjunto de datos `Rossi` (paquete `carData`), correspondiente al estudio de Rossi, Berk y Lenihan (1980).

## Estructura

```
reincidencia-supervivencia/
├── R/
│   ├── 00_setup.R               # paquetes, datos y funciones compartidas
│   ├── 01_exploracion.R         # descripción de los datos y censura
│   ├── 02_kaplan_meier.R        # Kaplan-Meier y log-rank
│   ├── 03_cox.R                 # modelo de Cox
│   ├── 04_diagnosticos.R        # Schoenfeld, martingala, deviance, dfbeta
│   ├── 05_covariable_tiempo.R   # empleo como covariable dependiente del tiempo
│   ├── 06_parametricos.R        # Weibull y otros, comparación con Cox
│   └── 99_citas.R               # citas de paquetes (citation()) y paquetes.bib
├── informe/
│   ├── informe.qmd              # informe en Quarto (máx. 10 páginas)
│   ├── referencias.bib          # bibliografía
│   └── paquetes.bib             # generado por R/99_citas.R
├── resultados/
│   ├── figuras/                 # gráficos generados
│   └── tablas/                  # tablas generadas (CSV)
├── run_all.R                    # corre todo el análisis en orden
├── _quarto.yml
└── reincidencia-supervivencia.Rproj
```

## Cómo reproducirlo

1. Abrir `reincidencia-supervivencia.Rproj` en RStudio (o ubicarse en la raíz del proyecto).
2. Correr el análisis completo:

   ```r
   source("run_all.R")
   ```

   Los paquetes que falten se instalan automáticamente (`survival`, `carData`, `survminer`, `ggplot2`, `knitr`).
3. Generar el informe (requiere [Quarto](https://quarto.org); para PDF, LaTeX, por ejemplo `quarto install tinytex`):

   ```bash
   quarto render informe/informe.qmd --to pdf
   ```

## Citas

- Para citar los paquetes de R: `citation("survival")`, `citation("carData")`, etc. `R/99_citas.R` imprime todas y genera `informe/paquetes.bib`.
- El informe usa por defecto el estilo de citas de Pandoc (autor-año). Para APA 7, descargar `apa.csl` del repositorio *Citation Style Language* a `informe/` y descomentar la línea `csl: apa.csl` del encabezado de `informe.qmd`.

## Subir a GitHub

Crear en GitHub un repositorio vacío y, desde esta carpeta:

```bash
git init
git add .
git commit -m "Estructura inicial del proyecto"
git branch -M main
git remote add origin https://github.com/<usuario>/reincidencia-supervivencia.git
git push -u origin main
```

## Referencias

- Moore, D. F. (2016). *Applied Survival Analysis Using R*. Springer.
- Rossi, P. H., Berk, R. A., & Lenihan, K. J. (1980). *Money, Work, and Crime: Experimental Evidence*. Academic Press.

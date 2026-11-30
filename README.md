# Tiempo hasta la reincidencia y puntaje COMPAS: análisis de supervivencia

Trabajo final de **Análisis de Supervivencia** (licenciatura en Estadística, 2026). Metodología basada en Moore (2016), *Applied Survival Analysis Using R*.

Se estudia cuánta información sobre el tiempo hasta un nuevo arresto agrega el puntaje COMPAS una vez conocidos edad, sexo, antecedentes y tipo de cargo, con modelos de Cox, bosques aleatorios de supervivencia, un análisis según raza y una simulación con submuestras.

## Datos

`data/cox-parsed.csv`, del repositorio público de ProPublica
([propublica/compas-analysis](https://github.com/propublica/compas-analysis), condado de Broward; Angwin et al., 2016).

## Estructura

```
├── data/cox-parsed.csv
├── informe/
│   ├── informe-compas.Rmd      # informe (R Markdown, bookdown::pdf_document2); contiene todo el código
│   ├── referencias.bib
│   ├── paquetes.bib            # generado con knitr::write_bib()
│   └── apa.csl
├── presentacion/
│   ├── presentacion_compas.qmd # defensa (Quarto, revealjs)
│   └── estilo.css
├── README.md
└── *.Rproj
```

## Cómo reproducirlo

1. Abrir el archivo `.Rproj` en RStudio.
2. Instalar los paquetes: `survival`, `survminer`, `randomForestSRC`, `ggplot2`, `dplyr`, `knitr`, `kableExtra`, `gridExtra`, `bookdown`.
3. Abrir `informe/informe-compas.Rmd` y hacer *Knit* a PDF (requiere LaTeX, p. ej. `tinytex::install_tinytex()`).
   La simulación y los bosques tardan; los resultados se guardan en caché (`cache=TRUE`).
4. Presentación (requiere [Quarto](https://quarto.org)): `quarto render presentacion/presentacion_compas.qmd`.
   Usa las figuras generadas por el informe en `informe/figuras/`.

Semilla de la partición de los bosques: `-2026`.

## Referencias

- Angwin, J., Larson, J., Mattu, S., & Kirchner, L. (2016). *Machine Bias*. ProPublica.
- Moore, D. F. (2016). *Applied Survival Analysis Using R*. Springer.

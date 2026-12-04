# Investigaciones

Repositorio de mis trabajos de investigación en economía, escritos en LaTeX (normas APA 7) y con los cálculos y gráficos hechos en R.

**Autor:** Johnny Leonardo Oviedo Samudio · **ORCID:** [0009-0009-9401-1395](https://orcid.org/0009-0009-9401-1395)

## Publicaciones

- **Beyond the founder's contacts: An agent-based model of entrepreneurial network transformation** (2026). *DecisionTech Review*, 6(1). Con J. D. Blandon Lacera y G.-D. Romero-Larramendia. [doi.org/10.47909/dtr.43](https://doi.org/10.47909/dtr.43)

## Contenido

### Banco Central del Paraguay: política monetaria y tasas de interés

| Investigación | Estado | Documento |
|---|---|---|
| **Tasas nominales activas (2011–2023)**: incidencia de la política monetaria en las tasas de interés activas de los bancos | Proyecto completo: planteamiento, marco teórico, marco metodológico y análisis estadístico | [PDF](BancoCentralParaguay/PoliticaMonetaria/Bancos/TasasNominalesActivas/TasasNominalesActivas.pdf) |
| **Tasas nominales pasivas (2011–2023)**: el mismo análisis sobre las tasas pasivas | En desarrollo | [PDF](BancoCentralParaguay/PoliticaMonetaria/Bancos/TasasNominalesPasivas/TasaPasiva.pdf) |
| **Financieras** | Datos reunidos; falta la investigación | — |

#### Tasas nominales activas

- **Pregunta:** ¿cuál es la incidencia de la política monetaria del Banco Central del Paraguay (BCP) en las tasas de interés bancarias entre 2011 y 2023?
- **Objetivos específicos:**
  1. Identificar las normativas y modificaciones del BCP que más influyeron en el periodo.
  2. Describir el comportamiento de las tasas nominales de los bancos.
  3. Determinar la relación entre la política monetaria y las tasas activas nominales.
- **Enfoque:** cuantitativo, de alcance correlacional, con análisis documental de los informes del BCP (tasa de referencia, PIB, inflación, oferta monetaria y encaje legal).
- **Análisis:** comportamiento de las tasas (consumo, comercial, desarrollo y crédito), correlaciones de Pearson y Spearman, y regresión lineal múltiple.

Asesor metodológico: Prof. Mag. Claudio Quintana · Asesora de contenido: Prof. Mag. Susana Auxiliadora Ortigoza

## Estructura

```
BancoCentralParaguay/PoliticaMonetaria/
├── Bancos/
│   ├── TasasNominalesActivas/
│   │   ├── TasasNominalesActivas.tex   # documento principal
│   │   ├── Preambulo/                  # paquetes y formato APA 7
│   │   ├── Secciones/                  # capítulos del documento
│   │   ├── Calculos_Graficos/          # scripts de R y datos en Excel
│   │   ├── Imagenes/                   # gráficos generados
│   │   └── Bibliografia.bib
│   └── TasasNominalesPasivas/          # misma estructura, en desarrollo
└── Financieras/
```

## Cómo reproducirlo

**Gráficos y estadística (R):** abrí RStudio con `Calculos_Graficos/` como carpeta de trabajo. Los scripts leen `comportamiento.xlsx` (tasas de los bancos) y `Politica.xlsx` (indicadores del BCP), ambos con datos mensuales de 2011 a 2023. Corré los scripts en este orden, porque cada uno usa los datos que carga el anterior:

1. `Paquetes.R`: instala y carga `ggplot2`, `readxl`, `lubridate`, `gridExtra`, `car` y `dplyr`.
2. `DatosComportamiento.R` y `Comportamiento.R`: comportamiento de las tasas.
3. `DatosCorrelaciones.R` y `GraficoCorrelaciones.R`: correlaciones de Pearson y Spearman.
4. `RegresionLinealMultiple.R`: regresión lineal múltiple para cada tasa.

**Documento (LaTeX):** compilá el `.tex` principal con `latexmk -pdf`. La bibliografía usa `biblatex` con `biber`.

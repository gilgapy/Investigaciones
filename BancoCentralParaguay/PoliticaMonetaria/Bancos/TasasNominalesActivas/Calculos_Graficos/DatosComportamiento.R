### Ingresar al directorio
setwd("~//Desktop/Investigaciones/BCP/Politica monetaria/Tasa nominal activa")

### Leer el archivo XLSX
TasasActivas <- read_excel("comportamiento.xlsx")

### Mostrar la estructura y primeras filas del DataFrame
str(TasasActivas)
head(TasasActivas)

### Filtrar las Columnas necesarias
Desarrollo <- TasasActivas[, c("Meses", "Desarrollo")]
Comerciales <- TasasActivas[, c("Meses", "Tasa comercial")]
Tarjetas <- TasasActivas[, c("Meses", "Tasas de tarjeta de credito")]
Consumo <- TasasActivas[, c("Meses", "Tasa de consumo")]

### Convertir la columna `Meses` a factor ordenado según el orden cronológico que ya tiene
TasasActivas$Meses <- factor(TasasActivas$Meses, levels = unique(TasasActivas$Meses), ordered = TRUE)

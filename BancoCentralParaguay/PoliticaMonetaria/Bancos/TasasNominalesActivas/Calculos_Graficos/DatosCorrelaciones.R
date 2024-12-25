### Cargar datos de política monetaria
PoliticaMonetaria <- read_excel("Politica monetaria datos estadisticos.xlsx")

# Verificar la estructura del archivo
str(PoliticaMonetaria)
head(PoliticaMonetaria)

### Combinar los datos usando la columna `Meses` o `Mes-Año`
datos_completos <- merge(TasasActivas, PoliticaMonetaria, by = "Meses")

### Convertir las columnas a numéricas (si no lo están)
datos_completos <- datos_completos %>%
  mutate(across(c(`Tasa de referencia`, `Tasa de inflacion`, `Oferta monetaria`, 
                  `Encaje legal`, PIB, Desarrollo, `Tasa comercial`, 
                  `Tasas de tarjeta de credito`, `Tasa de consumo`), as.numeric))

### Crear una columna promedio para política monetaria
datos_completos$PoliticaMonetaria <- rowMeans(datos_completos[, c("Tasa de referencia", "Tasa de inflacion", "Oferta monetaria", "Encaje legal", "PIB")], na.rm = TRUE)


### Correlación de Pearson
cor_pearson_desarrollo <- cor(datos_completos$PoliticaMonetaria, datos_completos$Desarrollo, method = "pearson")
cor_pearson_comercial <- cor(datos_completos$PoliticaMonetaria, datos_completos$`Tasa comercial`, method = "pearson")
cor_pearson_tarjeta <- cor(datos_completos$PoliticaMonetaria, datos_completos$`Tasas de tarjeta de credito`, method = "pearson")
cor_pearson_consumo <- cor(datos_completos$PoliticaMonetaria, datos_completos$`Tasa de consumo`, method = "pearson")

### Correlación de Spearman
cor_spearman_desarrollo <- cor(datos_completos$PoliticaMonetaria, datos_completos$Desarrollo, method = "spearman")
cor_spearman_comercial <- cor(datos_completos$PoliticaMonetaria, datos_completos$`Tasa comercial`, method = "spearman")
cor_spearman_tarjeta <- cor(datos_completos$PoliticaMonetaria, datos_completos$`Tasas de tarjeta de credito`, method = "spearman")
cor_spearman_consumo <- cor(datos_completos$PoliticaMonetaria, datos_completos$`Tasa de consumo`, method = "spearman")


### Resultados de Correlación de Pearson
cat("Correlación de Pearson:\n")
cat("Política Monetaria y Desarrollo:", cor_pearson_desarrollo, "\n")
cat("Política Monetaria y Tasa Comercial:", cor_pearson_comercial, "\n")
cat("Política Monetaria y Tarjetas de Crédito:", cor_pearson_tarjeta, "\n")
cat("Política Monetaria y Consumo:", cor_pearson_consumo, "\n\n")

### Resultados de Correlación de Spearman
cat("Correlación de Spearman:\n")
cat("Política Monetaria y Desarrollo:", cor_spearman_desarrollo, "\n")
cat("Política Monetaria y Tasa Comercial:", cor_spearman_comercial, "\n")
cat("Política Monetaria y Tarjetas de Crédito:", cor_spearman_tarjeta, "\n")
cat("Política Monetaria y Consumo:", cor_spearman_consumo, "\n")




# Crear un DataFrame con los resultados de las correlaciones
correlaciones <- data.frame(
  Variable1 = c("Desarrollo", "Comercial", "Tarjeta de Crédito", "Consumo"),
  Pearson = c(cor_pearson_desarrollo, cor_pearson_comercial, cor_pearson_tarjeta, cor_pearson_consumo),
  Spearman = c(cor_spearman_desarrollo, cor_spearman_comercial, cor_spearman_tarjeta, cor_spearman_consumo)
)

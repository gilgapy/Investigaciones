
##### Regresion lineal multiple para de desarrollo 
# Combinar los datos usando la columna 'Meses'
datos_completos <- merge(TasasActivas, PoliticaMonetaria, by = "Meses")

# Convertir las columnas necesarias a numéricas en caso de que no lo estén
datos_completos <- datos_completos %>%
  mutate(across(c(`Tasa de referencia`, `Tasa de inflacion`, `Oferta monetaria`, 
                  `Encaje legal`, PIB, Desarrollo), as.numeric))

# Ejecutar la regresión lineal múltiple para 'Desarrollo'
modelo_desarrollo <- lm(Desarrollo ~ `Tasa de referencia` + `Tasa de inflacion` + 
                          `Oferta monetaria` + `Encaje legal` + PIB, data = datos_completos)

# Mostrar el resumen del modelo para ver los resultados
summary(modelo_desarrollo)


# 1. Gráfico de Residuos vs Valores Ajustados
ggplot(data = datos_completos, aes(x = modelo_desarrollo$fitted.values, y = modelo_desarrollo$residuals)) +
  geom_point(color = "blue") +
  geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
  labs(title = "Residuos vs Valores Ajustados - Tasa de Desarrollo",
       x = "Valores Ajustados",
       y = "Residuos") +
  theme_minimal()
# 2. Gráficos de Dispersión Parcial para cada predictor
# Para realizar gráficos de dispersión parcial, necesitamos el paquete 'car'
install.packages("car")
library(car)

# Generar gráficos de dispersión parcial
avPlots(modelo_desarrollo, ask = FALSE, main = "Gráficos de Dispersión Parcial para Tasa de Desarrollo") 

##### Regresion linal multiple para comercial

# Leer los datos de comportamiento y política monetaria
TasasActivas <- read_excel("comportamiento.xlsx")
PoliticaMonetaria <- read_excel("Politica monetaria datos estadisticos.xlsx")

# Combinar los datos usando la columna 'Meses'
datos_completos <- merge(TasasActivas, PoliticaMonetaria, by = "Meses")

# Convertir las columnas necesarias a numéricas en caso de que no lo estén
datos_completos <- datos_completos %>%
  mutate(across(c(`Tasa de referencia`, `Tasa de inflacion`, `Oferta monetaria`, 
                  `Encaje legal`, PIB, `Tasa comercial`), as.numeric))

# Ejecutar la regresión lineal múltiple para 'Tasa comercial'
modelo_comercial <- lm(`Tasa comercial` ~ `Tasa de referencia` + `Tasa de inflacion` + 
                         `Oferta monetaria` + `Encaje legal` + PIB, data = datos_completos)

# Mostrar el resumen del modelo para ver los resultados
summary(modelo_comercial)
# 1. Gráfico de Residuos vs Valores Ajustados para la Tasa Comercial
ggplot(data = datos_completos, aes(x = modelo_comercial$fitted.values, y = modelo_comercial$residuals)) +
  geom_point(color = "blue") +
  geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
  labs(title = "Residuos vs Valores Ajustados - Tasa Comercial",
       x = "Valores Ajustados",
       y = "Residuos") +
  theme_minimal()

# 2. Gráficos de Dispersión Parcial para cada predictor en la Tasa Comercial
# Para gráficos de dispersión parcial necesitas el paquete 'car'


# Generar gráficos de dispersión parcial para la Tasa Comercial
avPlots(modelo_comercial, ask = FALSE, main = "Gráficos de Dispersión Parcial para Tasa Comercial")


###### Regresion lineal multiple para las tasas de consumo

# Ejecutar la regresión lineal múltiple para 'Tasa de consumo'
modelo_consumo <- lm(`Tasa de consumo` ~ `Tasa de referencia` + `Tasa de inflacion` + 
                       `Oferta monetaria` + `Encaje legal` + PIB, data = datos_completos)

# Mostrar el resumen del modelo para ver los resultados
summary(modelo_consumo)

#### grafico para la tasa de consumo

# 1. Gráfico de Residuos vs Valores Ajustados para la Tasa de Consumo
ggplot(data = datos_completos, aes(x = modelo_consumo$fitted.values, y = modelo_consumo$residuals)) +
  geom_point(color = "blue") +
  geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
  labs(title = "Residuos vs Valores Ajustados - Tasa de Consumo",
       x = "Valores Ajustados",
       y = "Residuos") +
  theme_minimal()

# 2. Gráficos de Dispersión Parcial para cada predictor en la Tasa de Consumo

# Generar gráficos de dispersión parcial para la Tasa de Consumo
avPlots(modelo_consumo, ask = FALSE, main = "Gráficos de Dispersión Parcial para Tasa de Consumo")


####### Regresion linal multiple de las tarjetas de credito

# Ejecutar la regresión lineal múltiple para 'Tasas de tarjeta de crédito'
modelo_tarjeta <- lm(`Tasas de tarjeta de credito` ~ `Tasa de referencia` + `Tasa de inflacion` + 
                       `Oferta monetaria` + `Encaje legal` + PIB, data = datos_completos)

# Mostrar el resumen del modelo para ver los resultados
summary(modelo_tarjeta)

### Grafico para las tarjetas

# 1. Gráfico de Residuos vs Valores Ajustados para la Tasa de Tarjetas de Crédito
ggplot(data = datos_completos, aes(x = modelo_tarjeta$fitted.values, y = modelo_tarjeta$residuals)) +
  geom_point(color = "blue") +
  geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
  labs(title = "Residuos vs Valores Ajustados - Tasa de Tarjetas de Crédito",
       x = "Valores Ajustados",
       y = "Residuos") +
  theme_minimal()


# Generar gráficos de dispersión parcial para la Tasa de Tarjetas de Crédito
avPlots(modelo_tarjeta, ask = FALSE, main = "Gráficos de Dispersión Parcial para Tasa de Tarjetas de Crédito")

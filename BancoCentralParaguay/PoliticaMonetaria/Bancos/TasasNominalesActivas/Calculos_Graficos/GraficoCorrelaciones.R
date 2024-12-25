ggplot(datos_completos, aes(x = PoliticaMonetaria, y = `Tasa comercial`)) +
  geom_point(color = "blue", size = 2) +
  geom_smooth(method = "lm", se = FALSE, color = "darkred") +  # Línea de tendencia lineal para Pearson
  labs(title = paste("Correlación de Pearson - Política Monetaria vs Tasa Comercial:", round(cor_pearson_comercial, 2)),
       x = "Política Monetaria (Promedio de Variables)", y = "Tasa Comercial") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 14))
  

######## Gráfico de dispersión de Spearman para Tasa Comercial
ggplot(datos_completos, aes(x = PoliticaMonetaria, y = `Tasa comercial`)) +
  geom_point(color = "green", size = 2) +
  geom_smooth(method = "loess", se = FALSE, color = "darkorange") +  # Línea de tendencia no lineal para Spearman
  labs(title = paste("Correlación de Spearman - Política Monetaria vs Tasa Comercial:", round(cor_spearman_comercial, 2)),
       x = "Política Monetaria (Promedio de Variables)", y = "Tasa Comercial") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 14))

######## Gráfico de dispersión de Pearson para Tasa de Desarrollo
ggplot(datos_completos, aes(x = PoliticaMonetaria, y = Desarrollo)) +
  geom_point(color = "blue", size = 2) +
  geom_smooth(method = "lm", se = FALSE, color = "darkred") +  # Línea de tendencia lineal para Pearson
  labs(title = paste("Correlación de Pearson - Política Monetaria vs Tasa de Desarrollo:", round(cor_pearson_desarrollo, 2)),
       x = "Política Monetaria (Promedio de Variables)", y = "Tasa de Desarrollo") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 14))

######### Gráfico de dispersión de Spearman para Tasa de Desarrollo
ggplot(datos_completos, aes(x = PoliticaMonetaria, y = Desarrollo)) +
  geom_point(color = "green", size = 2) +
  geom_smooth(method = "loess", se = FALSE, color = "darkorange") +  # Línea de tendencia no lineal para Spearman
  labs(title = paste("Correlación de Spearman - Política Monetaria vs Tasa de Desarrollo:", round(cor_spearman_desarrollo, 2)),
       x = "Política Monetaria (Promedio de Variables)", y = "Tasa de Desarrollo") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 14))


######## Gráfico de dispersión de Pearson para Tasas de Tarjetas de Crédito
ggplot(datos_completos, aes(x = PoliticaMonetaria, y = `Tasas de tarjeta de credito`)) +
  geom_point(color = "blue", size = 2) +
  geom_smooth(method = "lm", se = FALSE, color = "darkred") +  # Línea de tendencia lineal para Pearson
  labs(title = paste("Correlación de Pearson - Política Monetaria vs Tasas de Tarjetas de Crédito:", round(cor_pearson_tarjeta, 2)),
       x = "Política Monetaria (Promedio de Variables)", y = "Tasas de Tarjetas de Crédito") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 14))

######### Gráfico de dispersión de Spearman para Tasas de Tarjetas de Crédito
ggplot(datos_completos, aes(x = PoliticaMonetaria, y = `Tasas de tarjeta de credito`)) +
  geom_point(color = "green", size = 2) +
  geom_smooth(method = "loess", se = FALSE, color = "darkorange") +  # Línea de tendencia no lineal para Spearman
  labs(title = paste("Correlación de Spearman - Política Monetaria vs Tasas de Tarjetas de Crédito:", round(cor_spearman_tarjeta, 2)),
       x = "Política Monetaria (Promedio de Variables)", y = "Tasas de Tarjetas de Crédito") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 14))

######## Gráfico de dispersión de Pearson para Tasa de Consumo
ggplot(datos_completos, aes(x = PoliticaMonetaria, y = `Tasa de consumo`)) +
  geom_point(color = "blue", size = 2) +
  geom_smooth(method = "lm", se = FALSE, color = "darkred") +  # Línea de tendencia lineal para Pearson
  labs(title = paste("Correlación de Pearson - Política Monetaria vs Tasa de Consumo:", round(cor_pearson_consumo, 2)),
       x = "Política Monetaria (Promedio de Variables)", y = "Tasa de Consumo") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 14))

######### Gráfico de dispersión de Spearman para Tasa de Consumo
ggplot(datos_completos, aes(x = PoliticaMonetaria, y = `Tasa de consumo`)) +
  geom_point(color = "green", size = 2) +
  geom_smooth(method = "loess", se = FALSE, color = "darkorange") +  # Línea de tendencia no lineal para Spearman
  labs(title = paste("Correlación de Spearman - Política Monetaria vs Tasa de Consumo:", round(cor_spearman_consumo, 2)),
       x = "Política Monetaria (Promedio de Variables)", y = "Tasa de Consumo") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 14))

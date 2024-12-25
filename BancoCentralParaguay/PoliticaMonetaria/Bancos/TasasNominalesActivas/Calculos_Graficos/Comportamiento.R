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



# Gráfico para la Tasa de Desarrollo
p1 <- ggplot(TasasActivas, aes(x = Meses, y = Desarrollo, group = 1)) +
  geom_line(color = "green", size = 0.5) +
  geom_point(color = "green", size = 0.7) +
  scale_x_discrete(breaks = TasasActivas$Meses[seq(1, length(TasasActivas$Meses), by = 6)]) +
  labs(title = "Tasa de Desarrollo", x = "Mes-Año", y = "Valor de Tasa de Desarrollo") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 16),
        axis.text.x = element_text(angle = 90, hjust = 1))

# Gráfico para la Tasa Comercial
p2 <- ggplot(TasasActivas, aes(x = Meses, y = `Tasa comercial`, group = 1)) +
  geom_line(color = "green", size = 0.5) +
  geom_point(color = "green", size = 0.7) +
  scale_x_discrete(breaks = TasasActivas$Meses[seq(1, length(TasasActivas$Meses), by = 6)]) +
  labs(title = "Tasa Comercial", x = "Mes-Año", y = "Valor de Tasa Comercial") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 16),
        axis.text.x = element_text(angle = 90, hjust = 1))

# Gráfico para la Tasa de Tarjetas de Crédito
p3 <- ggplot(TasasActivas, aes(x = Meses, y = `Tasas de tarjeta de credito`, group = 1)) +
  geom_line(color = "green", size = 0.5) +
  geom_point(color = "green", size = 0.7) +
  scale_x_discrete(breaks = TasasActivas$Meses[seq(1, length(TasasActivas$Meses), by = 6)]) +
  labs(title = "Tasa de Tarjetas de Crédito", x = "Mes-Año", y = "Valor de Tasa de Tarjetas de Crédito") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 16),
        axis.text.x = element_text(angle = 90, hjust = 1))

# Gráfico para la Tasa de Consumo
p4 <- ggplot(TasasActivas, aes(x = Meses, y = `Tasa de consumo`, group = 1)) +
  geom_line(color = "green", size = 0.5) +
  geom_point(color = "green", size = 0.7) +
  scale_x_discrete(breaks = TasasActivas$Meses[seq(1, length(TasasActivas$Meses), by = 6)]) +
  labs(title = "Tasa de Consumo", x = "Mes-Año", y = "Valor de Tasa de Consumo") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 16),
        axis.text.x = element_text(angle = 90, hjust = 1))
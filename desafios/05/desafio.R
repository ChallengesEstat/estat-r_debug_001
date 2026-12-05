salarios <- c(2500, 3000, 3200, 2800, 4500, NA, 3100, 5000, 2900, 3500, 4200)
media <- mean(salarios, na.rm = TRUE)
mediana <- median(salarios, na.rm = TRUE)
desvio <- sd(salarios, na.rm = TRUE)
q1 <- quantile(salarios, 0.25, na.rm = TRUE)
q3 <- quantile(salarios, 0.75, na.rm = TRUE)
limite_superior <- q3 + 1.5 * (q3 - q1)
outliers <- salarios[salarios > limite_superior]
resultado <- data.frame(medida=c("Média","Mediana","Desvio padrão"), valor=c(media,mediana,desvio))

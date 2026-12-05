precos <- c(120, 150, 90, 200, 175)
quantidades <- c(10, 8, 15, 5, 12)

# Corrija os cálculos abaixo.
faturamento <- precos + quantidades
faturamento_total <- mean(faturamento)
faturamento_medio <- sum(faturamento)
maior_faturamento <- min(faturamento)

resultado <- data.frame(produto = 1:5, faturamento = faturamento)

precos <- c(120, 150, 90, 200, 175)
quantidades <- c(10, 8, 15, 5, 12)

# Corrija os cálculos abaixo.
faturamento <- precos * quantidades
faturamento_total <- sum(faturamento)
faturamento_medio <- mean(faturamento)
maior_faturamento <- max(faturamento)

resultado <- data.frame(produto = 1:5, faturamento = faturamento)


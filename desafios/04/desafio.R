library(dplyr)
vendas <- data.frame(
  regiao = c("Norte", "Sul", "Norte", "Sudeste", "Sul", "Sudeste", "Norte"),
  valor = c(1000, 1500, 800, 2000, 1200, 1800, 900),
  quantidade = c(2, 3, 1, 4, 2, 3, 2)
)
resultado <- vendas %>%
  group_by(regiao) %>%
  summarise(
    faturamento = sum(valor * quantidade),
    total_vendas = sum(quantidade),
    ticket_medio = sum(valor * quantidade) / sum(quantidade),
    .groups = "drop"
  ) %>%
  filter(faturamento > 3000) %>%
  arrange(desc(faturamento))



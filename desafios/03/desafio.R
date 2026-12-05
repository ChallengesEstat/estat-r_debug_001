library(tibble)
library(dplyr)
vendas <- tibble(
  produto = c("A", "B", "C", "A", "B"),
  regiao = c("Sudeste", "Sul", "Sudeste", "Norte", "Sul"),
  vendas = c(1000, 1500, 800, 1200, 900)
)
resultado <- vendas %>%
  filter(regiao == "Sudeste") %>%
  select(produto, vendas) %>%
  arrange(desc(vendas))

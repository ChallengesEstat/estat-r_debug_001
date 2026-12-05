library(tibble)
library(dplyr)
vendas <- tibble(
  regiao=c("Norte","Sul","Sudeste","Norte","Sul","Sudeste","Norte","Sul"),
  vendedor=c("Ana","Bruno","Carla","Ana","Bruno","Carla","Daniel","Eduarda"),
  faturamento=c(1000,1500,2500,1200,1800,2200,900,1700),
  quantidade=c(2,3,5,2,4,4,1,3)
)

resumo <- vendas %>% 
  group_by(regiao) %>% 
  summarise(
  faturamento_medio = sum(faturamento) / n(), 
  total_vendas = sum(quantidade),
  ticket_medio = sum(quantidade) / n(), 
  .groups="drop")

ranking <- vendas %>% 
  group_by(vendedor) %>% 
  summarise(faturamento = sum(faturamento * quantidade), .groups="drop") %>% 
  arrange(desc(faturamento))

participacao <- vendas %>%
  group_by(regiao) %>% 
  summarise(faturamento = sum(faturamento * quantidade), .groups="drop") %>%
  mutate(participacao = faturamento/sum(faturamento) * 100)

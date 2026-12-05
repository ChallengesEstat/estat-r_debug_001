library(tibble)
library(dplyr)
vendas <- tibble(
  regiao=c("Norte","Sul","Sudeste","Norte","Sul","Sudeste","Norte","Sul"),
  vendedor=c("Ana","Bruno","Carla","Ana","Bruno","Carla","Daniel","Eduarda"),
  faturamento=c(1000,1500,2500,1200,1800,2200,900,1700),
  quantidade=c(2,3,5,2,4,4,1,3)
)
resumo <- vendas %>% group_by(regiao) %>% summarise(
  faturamento_medio=sum(faturamento), total_vendas=mean(quantidade),
  ticket_medio=sum(quantidade)/sum(faturamento), .groups="drop")
ranking <- vendas %>% group_by(vendedor) %>% summarise(faturamento=mean(faturamento), .groups="drop") %>% arrange(faturamento)
participacao <- vendas %>% group_by(regiao) %>% summarise(faturamento=sum(faturamento), .groups="drop") %>%
  mutate(participacao=faturamento/mean(faturamento)*100)

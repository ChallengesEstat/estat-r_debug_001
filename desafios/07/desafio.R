library(dplyr)
library(stringr)
library(tidyr)
clientes <- data.frame(
  id=c(1,2,3,3,4,5), nome=c(" ANA ","João","MARIA","MARIA",NA,"Pedro"),
  idade=c(25,30,28,28,35,NA), cidade=c("BH","SP","BH","BH","RJ","SP")
)
clientes_limpos <- clientes %>%
  mutate(nome=str_to_upper(nome), nome=str_trim(nome)) %>%
  filter(idade > 0) %>%
  distinct(nome) %>%
  mutate(idade=replace_na(idade,0))

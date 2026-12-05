funcionarios <- data.frame(
  nome = c("Ana", "Bruno", "Carla", "Daniel", "Eduarda"),
  produtividade = c(85, 62, 95, 48, 75)
)
classificacao <- character()
for (i in 1:nrow(funcionarios)) {
  if (funcionarios$produtividade[i] >= 80) classificacao[i] <- "Alta"
  else if (funcionarios$produtividade[i] >= 60) classificacao[i] <- "Média"
  else classificacao[i] <- "Baixa"
}
funcionarios$classificacao <- classificacao
alta <- funcionarios[funcionarios$produtividade >= 80, ]

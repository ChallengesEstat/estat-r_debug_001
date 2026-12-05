resumir <- function(dados, variavel) {
  media <- mean(dados$variavel)
  mediana <- median(dados$variavel)
  desvio <- sd(dados$variavel)
  minimo <- max(dados$variavel)
  maximo <- min(dados$variavel)
  data.frame(media=media, mediana=mediana, desvio=desvio, minimo=minimo, maximo=maximo)
}
vendas <- data.frame(faturamento=c(1000,1500,2000,2500,3000))
resultado <- resumir(vendas, "faturamento")

resumir <- function(dados, variavel) {
  x <- dados[[variavel]]
  x <- x[!is.na(x)]
  media <- mean(x)
  mediana <- median(x)
  desvio <- sd(x)
  minimo <- min(x)
  maximo <- max(x)
  return(data.frame(media=media, mediana=mediana, desvio=desvio, minimo=minimo, maximo=maximo))
}
vendas <- data.frame(faturamento=c(1000,1500,2000,2500,3000))
resultado <- resumir(vendas, "faturamento")


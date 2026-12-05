library(testthat)
test_that("retorno da função", { expect_named(resultado,c("media","mediana","desvio","minimo","maximo")); expect_equal(resultado$media,2000) })

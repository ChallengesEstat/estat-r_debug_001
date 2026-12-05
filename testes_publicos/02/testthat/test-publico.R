library(testthat)
test_that("classificação de produtividade", { expect_equal(funcionarios$classificacao, c("Alta","Média","Alta","Baixa","Média")) })

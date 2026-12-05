library(testthat)
test_that("faturamento regional filtrado", { expect_equal(resultado$regiao,"Sudeste"); expect_equal(resultado$faturamento,3800) })

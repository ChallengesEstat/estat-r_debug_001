library(testthat)
test_that("IDs únicos e colunas preservadas", { expect_equal(anyDuplicated(clientes_limpos$id),0L); expect_named(clientes_limpos,c("id","nome","idade","cidade")) })

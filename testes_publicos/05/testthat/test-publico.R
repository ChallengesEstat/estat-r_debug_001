library(testthat)
test_that("medidas não retornam NA", { expect_true(all(is.finite(resultado$valor))) })

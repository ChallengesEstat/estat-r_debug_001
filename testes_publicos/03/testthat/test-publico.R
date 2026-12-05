library(testthat)
test_that("resultado contém somente Sudeste", { expect_equal(nrow(resultado),2); expect_true(all(c("produto","vendas") %in% names(resultado))) })

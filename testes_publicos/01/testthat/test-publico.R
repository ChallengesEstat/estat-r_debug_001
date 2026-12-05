library(testthat)
test_that("faturamento individual e total", { expect_equal(faturamento, c(1200,1200,1350,1000,2100)); expect_equal(faturamento_total,6850) })

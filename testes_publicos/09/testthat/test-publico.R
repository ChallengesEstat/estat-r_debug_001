library(testthat)
test_that("participação regional soma 100%", { expect_equal(sum(participacao$participacao),100,tolerance=1e-8) })

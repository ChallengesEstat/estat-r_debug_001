library(testthat)
test_that("objeto gráfico", { expect_s3_class(grafico,"ggplot"); expect_gte(length(grafico$layers),2) })

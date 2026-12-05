library(testthat)

test_that("faturamento regional filtrado", {
  
  expect_equal(nrow(resultado), 3)
  
  expect_equal(
    resultado$regiao,
    c("Sudeste", "Sul", "Norte")
  )
  
  expect_equal(
    resultado$faturamento,
    c(13400, 6900, 4600)
  )
  
  expect_equal(
    resultado$total_vendas,
    c(7, 5, 5)
  )
  
  expect_equal(
    resultado$ticket_medio,
    c(13400/7, 6900/5, 4600/5)
  )
  
  expect_true(all(resultado$faturamento > 3000))
  
  expect_equal(
    resultado$faturamento,
    sort(resultado$faturamento, decreasing = TRUE)
  )
})
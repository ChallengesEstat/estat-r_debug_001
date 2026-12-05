# Motor local público: tentativas ilimitadas; logs ficam apenas nesta máquina.
args <- commandArgs(trailingOnly=TRUE)
ids <- if (length(args)) args else c("01", "03", "04", "05", "06", "07", "09")
if (!requireNamespace("testthat", quietly=TRUE)) stop("Instale testthat: install.packages('testthat')")
if (!dir.exists("logs")) dir.create("logs")
logfile <- file.path("logs", paste0("execucao_", format(Sys.time(), "%Y%m%d_%H%M%S"), ".txt"))
con <- file(logfile, open="wt")
sink(con, split=TRUE)
on.exit({sink(); close(con)}, add=TRUE)
cat("EJ R Debug Challenges |", format(Sys.time()), "\n")
for (id in ids) {
  arquivo <- file.path("desafios", id, "desafio.R")
  teste <- file.path("testes_publicos", id, "testthat")
  cat("\n--- Desafio", id, "---\n")
  if (!file.exists(arquivo)) { cat("Arquivo não encontrado.\n"); next }
  env <- new.env(parent=globalenv())
  tryCatch(sys.source(arquivo, envir=env), error=function(e) cat("Erro ao executar código:", conditionMessage(e), "\n"))
  if (dir.exists(teste)) {
    tryCatch(testthat::test_dir(teste, env=env, reporter="summary", stop_on_failure=TRUE), error=function(e) cat("Falha nos testes:", conditionMessage(e), "\n"))
  } else cat("Ainda não há testes públicos para este desafio.\n")
}
cat("\nLog salvo localmente em:", logfile, "\n")

# EJ R Debug Challenges — Repositório do trainee

Este repositório contém os enunciados e os códigos iniciais dos desafios de R.

## Como começar

1. Clone seu repositório individual.
2. Abra o projeto no RStudio ou Posit.
3. Instale as dependências uma única vez:

```r
install.packages(c("testthat", "dplyr", "tibble", "tidyr", "stringr", "ggplot2", "readr"))
```

4. Leia `docs/regras.md`.
5. Corrija os arquivos em `desafios/`.
6. Execute quantas vezes quiser:

```bash
Rscript run_teste.R
```

Por padrão, o script executa os desafios obrigatórios (01, 03, 04, 05, 06, 07 e 09) e cria logs locais em `logs/`. Os desafios 02 e 08 são opcionais; execute-os individualmente com `Rscript run_teste.R 02` ou `Rscript run_teste.R 08`. Os logs são ignorados pelo Git e não são enviados à diretoria.

## Submissão oficial

Quando terminar, envie o commit final à diretoria conforme as instruções recebidas. A diretoria selecionará o SHA do commit para a única avaliação oficial. Não dispare workflows neste repositório.

## Importante

- Não altere os nomes dos objetos exigidos nos enunciados.
- Você pode utilizar soluções diferentes, desde que atendam aos resultados e requisitos.
- Os testes locais são orientativos; a avaliação oficial possui testes adicionais não publicados.

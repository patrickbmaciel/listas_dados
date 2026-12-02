# Listas de Ciência de Dados

Este repositório reúne o desenvolvimento e a resolução das listas de exercícios da disciplina de Ciência de Dados do Mestrado em Economia Aplicada. As atividades vão dos fundamentos de programação e da análise de dados aos bancos de dados relacionais e às redes neurais.

## Listas de exercícios

- **1ª lista.** Fundamentos de programação em R e Python e análise de planilhas sobre PIB per capita, publicações acadêmicas e população de cidades. [Pasta](1a_lista/) · [Resolução em HTML](1a_lista/1a_lista.html)
- **2ª lista.** Exercícios de consultas, junções e atualizações em SQL com dados de uma loja e de uma farmácia de manipulação. A resolução em R Markdown exibe os comandos e os executa em SQLite em memória. [Pasta](2a_lista/) · [Resolução em HTML](2a_lista/2a_lista.html)
- **3ª lista.** Análise exploratória em R de avaliações de filmes, com estatísticas e gráficos sobre notas, usuários, gêneros e evolução das avaliações ao longo do tempo. [Pasta](3a_lista/) · [Resolução em HTML](3a_lista/3a_lista.html)
- **4ª lista.** Exercícios teóricos sobre descida do gradiente, redes neurais, funções de ativação e avaliação de modelos com bases de treino e teste. [Pasta](4a_lista/) · [Resolução em PDF](4a_lista/resolucao_4a_lista.pdf) · [Resolução em Word](4a_lista/resolucao_4a_lista.docx)

## Materiais de apoio

- **Python para Todos**, de Charles R. Severance. Introdução à programação e à exploração de dados com Python 3. [PDF](docs/Python_para_Todos.pdf)
- **Inteligência Artificial — Conceitos e Fundamentos Matemáticos**, de Leonardo Costa Ribeiro. Apresenta fundamentos de regressão, descida do gradiente e redes neurais. [PDF](docs/Livro_IA_Leonardo_Ribeiro.pdf)
- **R para Ciência de Dados**, 2ª edição em português. Aborda importação, organização, transformação e visualização de dados em R. [Arquivo com o endereço](docs/link_livro_r.txt) · [Livro on-line](https://pt.r4ds.hadley.nz/)

## Como reproduzir as listas 2 e 3

Instale R e use o Pandoc fornecido pelo RStudio ou disponível no `PATH`. No console do R, instale os pacotes dos dois relatórios.

```r
install.packages(c("knitr", "rmarkdown", "DBI", "RSQLite",
                   "readxl", "dplyr", "tidyr", "ggplot2", "patchwork"),
                 repos = "https://cloud.r-project.org")
```

Abra o projeto no RStudio e execute estes comandos no console do R, a partir da raiz do repositório.

```r
rmarkdown::render("2a_lista/2a_lista.Rmd")
rmarkdown::render("3a_lista/3a_lista.Rmd")
```

Cada HTML é gerado na pasta da lista. Ao executar blocos manualmente, use essa pasta como diretório de trabalho. A Lista 2 carrega os scripts da loja e da farmácia em dois bancos SQLite locais e em memória. A Lista 3 lê a aba `Sheet1` de `Avaliacoes_Filmes.xlsx`.

A 1ª lista usa Python. Suas dependências estão em [requirements.txt](requirements.txt).

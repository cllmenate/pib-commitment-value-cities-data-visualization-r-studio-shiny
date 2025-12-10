# Análise Exploratória de Dados de Empenho e PIB de Municípios Gaúchos

## Descrição
Este repositório contém uma aplicação Shiny em R para visualização exploratória de dados de empenho e PIB por município do estado do Rio Grande do Sul. A aplicação gera histogramas, boxplots, um gráfico de dispersão e gráficos para identificar os maiores valores absolutos e as maiores proporções de empenho em relação ao PIB.

## Conteúdo do repositório
- `app.R` — aplicação Shiny principal (UI + server).
- `dados.csv` — arquivo de dados (está incluído no repositório). Deve estar no mesmo diretório que `app.R`.

## Pré-requisitos
- R (versão recente recomendada)
- Pacotes R:
  - shiny
  - RColorBrewer

## Instalação dos pacotes necessários
Abra o R ou RStudio e execute:
```r
install.packages(c("shiny", "RColorBrewer"))
```

## Como executar a aplicação localmente
1. Clone ou baixe este repositório.
2. Verifique que `dados.csv` esteja no mesmo diretório que `app.R`.
3. No R ou RStudio, defina o diretório de trabalho para a pasta do projeto e execute:
```r
library(shiny)
runApp(".")
```
Ou, dentro do RStudio, abra `app.R` e clique em "Run App".

Formato esperado dos dados (`dados.csv`)
A aplicação lê o CSV com separador `;` (ponto e vírgula) e espera pelo menos as seguintes colunas:
- MUNICIPIO — nome do município (string)
- VALOREMPENHO — valor absoluto do empenho (numérico)
- PIB — Produto Interno Bruto do município (numérico)

### Observações:
- A aplicação calcula uma coluna `PROPORCAO = VALOREMPENHO / PIB`. Certifique-se de que `PIB` não contenha zeros (ou trate-os) para evitar divisões por zero.
- O CSV é lido com `stringsAsFactors = FALSE`; formate as colunas conforme necessário.
- Valores ausentes (`NA`) são tratados pontualmente em algumas visualizações (por exemplo, `na.omit` em boxplots), mas é recomendável limpar e validar os dados antes da análise.

## Visualizações e saídas geradas
A interface apresenta:
- Tabelas de resumo (summary) para `VALOREMPENHO` e `PIB` (estatísticas descritivas).
- Histogramas para Empenho e PIB.
- Boxplots (outline = FALSE) para Empenho e PIB.
- Gráfico de dispersão: Empenho (eixo X) vs PIB (eixo Y).
- Top 10:
  - Maiores Empenhos — gráfico de barras com legenda dos municípios.
  - Maiores PIBs — gráfico de pizza com legenda dos municípios.
  - Maiores Gastos em Proporção ao PIB — gráfico de barras com legenda.
- As paletas de cores são obtidas via `RColorBrewer`.

## O que é e por que usamos Shiny
- O que é Shiny:
  Shiny é um framework em R que permite construir aplicações web interativas diretamente a partir de código R, sem exigir conhecimentos avançados de HTML/CSS/JavaScript.
- Por que usar Shiny nesta aplicação:
  - Interatividade imediata: transforma análises estáticas em painéis interativos para investigação dos dados.
  - Integração com o ecossistema R: permite reaproveitar código R e bibliotecas já utilizadas na análise (por exemplo, manipulação de dados e visualizações).
  - Fácil distribuição: apps Shiny podem ser executados localmente, em servidores (shiny-server) ou em serviços de hospedagem (shinyapps.io).
  - Prototipação rápida: ideal para demonstrar resultados e permitir que usuários explorem conjuntos de dados sem precisar programar.

## Melhorias recomendadas
- Adicionar controles reativos (filtros por município, intervalo de datas/anos, seleção top-N).
- Migrar visualizações para `ggplot2` para maior flexibilidade estética e compatibilidade com temas.
- Incluir downloads de relatórios (HTML/PDF) e exportação de tabelas filtradas.
- Adicionar documentação e testes básicos para garantir reprodutibilidade.

## Licença
Nenhuma licença está especificada no repositório. Recomenda-se adicionar um arquivo `LICENSE` (por exemplo, MIT, GPL-3.0) se desejar estabelecer termos de uso e contribuição.

## Contribuições
Contribuições são bem-vindas. Abra issues para:
- correções e melhorias nas visualizações;
- inclusão de filtros e controles;
- melhoria do tratamento de dados;
- adição de exemplos e testes.

## Contato
Para dúvidas ou sugestões: abra uma issue neste repositório.

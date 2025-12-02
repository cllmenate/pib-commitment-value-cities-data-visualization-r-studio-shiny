
library(shiny)
library(RColorBrewer)

dados = read.csv("dados.csv", sep = ";")

# Define UI for application that draws a histogram
ui <- fluidPage(

    # Application title
    titlePanel("Análise Exploratória de Dados de Empenho e PIB de Municípios Gaúchos"),

    fluidRow(
      column(
        2,
        h3(textOutput("T_Empenho")),
        tableOutput("S_Empenho"),
      ),
      column(
        4,
        plotOutput("Hist_Empenho"),
      ),
      column(
        2,
        h3(textOutput("T_PIB")),
        tableOutput("S_PIB"),
      ),
      column(
        4,
        plotOutput("Hist_PIB"),
      ),
    ),
    fluidRow(
      column(
        3,
        plotOutput("Box_Empenho"),
      ),
      column(
        3,
        plotOutput("Box_PIB"),
      ),
      column(
        6,
        plotOutput("Disp"),
      ),
    ),
    fluidRow(
      column(
        4,
        plotOutput("Maiores_Empenhos"),
      ),
      column(
        4,
        plotOutput("Maiores_PIBs"),
      ),
      column(
        4,
        plotOutput("Maior_Proporcao"),
      ),
    ),

)

# Define server logic required to draw a histogram
server <- function(input, output) {

    output$T_Empenho = renderText({"Dados de Empenho"})
    output$S_Empenho = renderTable({ as.array(summary(dados$VALOREMPENHO)) })
    output$T_PIB = renderText({"Dados de PIB"})
    output$S_PIB = renderTable({ as.array(summary(dados$PIB)) })
    
    output$Hist_Empenho = renderPlot({
      hist(
        dados$VALOREMPENHO,
        main = "Valores de Empenho",
        col = brewer.pal(3, "Paired"),
        xlab = "Empenho",
        ylab = "Valores (R$)",
      )
    })
    output$Hist_PIB = renderPlot({
      hist(
        dados$PIB,
        main = "Valores de PIB",
        col = brewer.pal(3, "Pastel1"),
        xlab = "PIB",
        ylab = "Valores (R$)",
      )
    })
    
    output$Box_Empenho = renderPlot({
      boxplot(
        dados$VALOREMPENHO,
        main = "Valores de Empenho",
        col = brewer.pal(3, "Paired"),
        xlab = "Empenho",
        ylab = "Valores (R$)",
        outline = F,
        horizontal = T,
      )
    })
    output$Box_PIB = renderPlot({
      boxplot(
        dados$PIB,
        main = "Valores de PIB",
        col = brewer.pal(3, "Pastel1"),
        xlab = "PIB",
        ylab = "Valores (R$)",
        outline = F,
        horizontal = T,
      )
    })
    
    output$Disp = renderPlot({
      plot(
        dados$VALOREMPENHO, dados$PIB,
        main = "Empenho vs PIB",
        xlab = "Empenho",
        ylab = "PIB",
        pch = 19,
        col = "blue",
      )
    })
    
    M_Empenho = head(dados[order(-dados$VALOREMPENHO),], 10)
    
    output$Maiores_Empenhos = renderPlot({
      barplot(
        M_Empenho$VALOREMPENHO,
        col = brewer.pal(10, "RdBu"),
        las = 2,
        main = "Maiores Empenhos",
        xlab = "Empenhos",
      )
      legend(
        "topright",
        legend = M_Empenho$MUNICIPIO,
        col = brewer.pal(10, "RdBu"),
        lty = 1:2,
        cex = 0.6,
        ncol = 2,
        lwd = 4,
      )
    })
    
    M_PIB = head(dados[order(-dados$PIB),], 10)
    
    output$Maiores_PIBs = renderPlot({
      pie(
        M_PIB$PIB,
        col = brewer.pal(10, "Spectral"),
        las = 2,
        main = "Maiores PIBs",
        xlab = "PIBs",
      )
      legend(
        "topright",
        legend = M_PIB$MUNICIPIO,
        col = brewer.pal(10, "Spectral"),
        lty = 1:2,
        cex = 0.6,
        ncol = 2,
        lwd = 4,
      )
    })
    
    dados$PROPORCAO = dados$VALOREMPENHO / dados$PIB
    M_Prop = head(dados[order(-dados$PROPORCAO),], 10)
    
    output$Maior_Proporcao = renderPlot({
      barplot(
        M_Prop$PROPORCAO,
        col = brewer.pal(10, "Set3"),
        las = 2,
        main = "Maiores Gastos em Proporção ao PIB",
        xlab = "Proporção",
      )
      legend(
        "topright",
        legend = M_Prop$MUNICIPIO,
        col = brewer.pal(10, "Set3"),
        lty = 1:2,
        cex = 0.6,
        ncol = 2,
        lwd = 4,
      )
    })

}

# Run the application 
shinyApp(ui = ui, server = server)

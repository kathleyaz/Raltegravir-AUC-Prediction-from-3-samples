library(xgboost)
library(shiny)
library(dplyr)
library(tidymodels)
library(SHAPforxgboost)
library(ggplot2)
library(shinythemes)
library(DALEX)
library(bslib)
library(iBreakDown)

# Carregar modelo
modelo <- tryCatch(
  readRDS("model_xgboost2021FIM.rds"),
  error = function(e) {
    showNotification("Erro ao carregar o modelo", type = "error")
    NULL
  }
)

explainer <- tryCatch(
  readRDS("explainer_externalxgb2021FIM.rds"),
  error = function(e) {
    showNotification("Erro ao carregar o explainer", type = "error")
    NULL
  }
)
# redefinir a função de predição do explainer para extrair apenas os valores previstos, garantindo compatibilidade com os métodos de explicação do DALEX.
explainer$predict_function <- function(model, newdata) {
  predict(model, new_data = newdata)$.pred
}

server <- function(input, output, session) {
  
#--------------- calculo AUC 
  # Quando o botão for clicado, faz a previsão
  auc_prediction <- eventReactive(input$pred_button, {
    req(modelo)
    
    dados_input <- data.frame(
      C05 = as.numeric(input$C05),
      C2  = as.numeric(input$C2),
      C4  = as.numeric(input$C4)
    )
    
    pred <- predict(modelo, new_data = dados_input)
    pred$.pred[1]  # Retorna apenas o valor numérico
  })
  
  # Exibe o resultado numérico da previsão
  output$auc_output <- renderText({
    req(auc_prediction())
    paste("AUC 0-12h predicted:", round(auc_prediction(), 2), "mg·h/L")
  })
  
#-------------------------gráfico
  output$breakdown_plot <- renderPlot({
    req(input$pred_button)  # Esperar o botão ser clicado
    
    # Criar o dataframe com os inputs
    dados_input <- data.frame(
      C05 = as.numeric(input$C05),
      C2 = as.numeric(input$C2),
      C4 = as.numeric(input$C4)
    )
    
    # Gerar a explicação (breakdown)
    explicacao <- DALEX::predict_parts(
      explainer = explainer,
      new_observation = dados_input,
      type = "break_down"
    )
    
    # Plotar o gráfico (tipo waterfall, mais intuitivo)
    plot(explicacao, plot_type = "waterfall")
  })
  
}


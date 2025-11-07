library(bslib)
library(shiny)

ui <- fluidPage(
  
  # Tema moderno com bslib (Bootstrap 5)
  theme = bs_theme(bootswatch = "flatly", base_font = font_google("Roboto")),
  
  titlePanel("Raltegravir AUC Prediction using Machine Learning"),
  
  sidebarLayout(
    sidebarPanel( #C0.5 (0.004 -17.3), C2 (0.02 - 15.7), and C4 (0.03 - 9.8)
      h4("Input concentrations (mg/L)", style = "margin-top: 10px;"),
      numericInput("C05", "C0.5", value = NA_real_, min = 0),
      helpText("Values between 0.004 and 17.3 mg/L are accepted, model has not been tested for values out of this range"),
      
      numericInput("C2", "C2", value = NA_real_, min = 0),
      helpText("Values between 0.02 and 15.7 mg/L are accepted, model has not been tested for values out of this range"),
      
      numericInput("C4", "C4", value = NA_real_, min = 0),
      helpText("Values between 0.03 and 9.8 mg/L are accepted, model has not been tested for values out of this range"),
      
      br(),
      
      actionButton("pred_button", "Calculate AUC", class = "btn btn-success btn-lg")
    ),
    
  
    mainPanel(
      wellPanel(
        h4("Prediction Result"),
        div(style = "font-size: 32px; font-weight: bold; color: #d9534f;",
            textOutput("auc_output")),
        #div(style = "font-size: 18px; color: #337ab7; margin-top: 5px;",
            #"Expected range: AUC between 6.2 and 20.0 mg·h/L"),
        #tags$hr(),
        #div(style = "font-size: 12px; color: gray;",
            #"Reference: Nachman S, Alvero C, Acosta EP, Teppler H, Homony B, Graham B, et al. Pharmacokinetics and 48-week safety and efficacy of raltegravir for oral suspension in human immunodeficiency virus type-1-infected children 4 weeks to 2 years of age. J Pediatric Infect Dis Soc. Dec 2015;4(4):e76‑83.")
      ),
      
      h4("Model Explanation"),
      plotOutput("breakdown_plot", height = "400px")
    )
  )
)

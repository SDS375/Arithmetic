library(shiny)

ui <- fluidPage(
    titlePanel("Let's Do Arithmetic!"),
    sidebarLayout(
        sidebarPanel(
            numericInput(inputId = "number1",
                         label = "Number 1",
                         value = 0),
            numericInput(inputId = "number2",
                         label = "Number 2",
                         value = 0),
            actionButton("add", "Add"),
            actionButton("multiply", "Multiply")
        ),
        mainPanel(
            h2("The sum of the two numbers is:"),
            textOutput("sum"),
        )
    )
    
)

server <- function(input, output) {
  res <- reactiveVal(NULL)   
  observeEvent(input$add, {
    res(isolate(input$number1) + isolate(input$number2))
  })
  observeEvent(input$multiply, {
    res(isolate(input$number1) * isolate(input$number2))
  })
  output$sum <- renderText({
    if (is.null(res())) "Click Add or Multiply."
    else as.character(res())
  })
}


shinyApp(ui = ui, server = server)



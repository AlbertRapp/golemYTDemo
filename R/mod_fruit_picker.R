#' fruit_picker UI Function
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @noRd
#'
#' @importFrom shiny NS tagList
mod_fruit_picker_ui <- function(id) {
  ns <- NS(id)
  tagList(
    selectInput(
      ns('my_selection'),
      "What's your favorite fruit?",
      choices = stringr::fruit
    ),
    textOutput(ns('selection_output'))
  )
}

#' fruit_picker Server Functions
#'
#' @noRd
mod_fruit_picker_server <- function(id) {
  moduleServer(id, function(input, output, session) {
    ns <- session$ns
    output$selection_output <- renderText({
      generate_fruit_text(input$my_selection)
    })
  })
}

## To be copied in the UI
# mod_fruit_picker_ui("fruit_picker_1")

## To be copied in the server
# mod_fruit_picker_server("fruit_picker_1")

tryCatch(
  {
    library(shiny)

    ui <- bslib::page_fluid(
      mod_fruit_picker_ui("fruit_picker_1")
    )

    server <- function(input, output, session) {
      mod_fruit_picker_server("fruit_picker_1")
    }

    shinyApp(ui, server)
  },
  error = function(e) {}
)

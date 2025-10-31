library(shiny)
library(shinythemes)
library(dplyr)
library(tidyr)
library(ggplot2)
library(plotly)

load("master_data_clean.RData")

ui <- fluidPage(
  theme = shinytheme("flatly"),
  titlePanel("Global Development Dashboard"),
  sidebarLayout(
    sidebarPanel(
      h4("Dashboard Controls"),
      selectInput(
        inputId = "selected_countries",
        label = "Select Countries (for Time Series):",
        choices = sort(unique(master_df$country)),
        selected = c("India", "China", "United States", "Pakistan"),
        multiple = TRUE
      ),
      selectInput(
        inputId = "timeseries_y_var",
        label = "Select Indicator for Time Series:",
        choices = c(
          "GDP per Capita" = "gdp_per_capita",
          "Life Expectancy" = "life_expectancy",
          "Population" = "population"
        ),
        selected = "gdp_per_capita"
      )
    ),
    
    mainPanel(
      h4("Indicator Over Time for Selected Countries"),
      plotlyOutput("timeSeriesPlot", height = "500px")
    )
  )
)

server <- function(input, output) {
  time_series_data <- reactive({
    master_df %>%
      filter(country %in% input$selected_countries)
  })
  
  output$timeSeriesPlot <- renderPlotly({
    df <- time_series_data()
    p <- ggplot(df, aes(x = year, y = .data[[input$timeseries_y_var]], color = country,
                        text = paste(
                          "Country:", country,
                          "<br>Year:", year,
                          "<br>Value:", round(.data[[input$timeseries_y_var]], 2)
                        ))) +
      geom_line(size = 1) +
      geom_point() +
      labs(
        title = "Indicator Over Time",
        x = "Year",
        y = "Selected Indicator Value",
        color = "Country"
      ) +
      theme_minimal()
    ggplotly(p, tooltip = "text")
  })
  
}

shinyApp(ui, server)


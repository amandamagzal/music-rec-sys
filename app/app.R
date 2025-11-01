# Load libraries
library(shiny)
library(shinythemes)
library(tidyverse)



# Preparations

# Get data frame
dat <- read.csv("lastfm-matrix-germany.csv")
dat <- dat[, 2:ncol(dat)] %>% filter_all(any_vars(. != 0))

# Get artists names
artists <- colnames(dat)

# Get CF recommendations
CF.df <- read.csv("CF.csv")

# Get AR recommendations
AR.df <- read.csv("AR.csv")


# Define UI for application
ui <- fluidPage(
    theme = shinytheme('darkly'),
    
    tags$h1('Music Recommendation System'),
    tags$em('Amanda Magzal'),
    tags$hr(),
    tags$p('This system recommends artists you might like based on the artist you select, using two different recommendation engines.'),
    
    tags$hr(),
    
    fluidRow(
        column(4, offset = 0.5,
               # combo box to select an artist
               selectInput(inputId = 'artist', 
                           label = 'Select an artist', 
                           choices = artists),
        )
    ),
    
    tags$hr(),
    
    # CF algorithm
    fluidRow(
        column(6, offset = 0.5,
               tags$h3('Item-Based Collaborative Filtering'),
               tags$br(), 
               # output table of recommended artists
               tags$strong('Top 5 recommendations'),
               tableOutput('CF.rec.table'))
    ),
    
    tags$hr(),
    
    # AR algorithm
    fluidRow(
        column(6, offset = 0.5,
               tags$h3('Association Rules'),
               tags$br(), 
               # output table of recommended artists
               tags$strong('Top 5 recommendations'),
               tableOutput('AR.rec.table'))
    )

)



# Define server logic
server <- function(input, output) {

    output$CF.rec.table <- renderTable({
        CF.df %>% filter(X == input$artist) %>% select(Option.1:Option.5)
    }, align = 'c', colnames = FALSE)
    
    output$AR.rec.table <- renderTable({
        AR.df %>% filter(X == input$artist) %>% select(Option.1:Option.5)
    }, align = 'c', colnames = FALSE)
 
}



# Run the application 
shinyApp(ui = ui, server = server)



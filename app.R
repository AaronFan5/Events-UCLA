
library(shiny)
library(bslib)
library(shinyWidgets)
library(leaflet)
library(leaflet.extras)
library(htmltools)
library(DBI)
library(RPostgres)
library(pool)
library(lubridate)
library(dplyr)

source("R/map.R")
source("R/event_display.R")

# Choose between mock data and Supabase
if (Sys.getenv("USE_MOCK_DATA") == "true") {
  source("R/mock_data.R")
} else {
  source("R/data.R")
}

source("R/UI.R")
source("R/server.R")

shinyApp(ui = ui, server = server)


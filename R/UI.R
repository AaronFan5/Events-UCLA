# Time choices every 15-minutes
time_choices <- sprintf(
  "%02d:%02d",
  rep(0:23, each = 4),
  rep(c(0, 15, 30, 45), times = 24)
)

ui <- fluidPage(
  
theme = bs_theme(
version = version_default(),
bootswatch = "zephyr",
primary = "#2774AE",
secondary = "#FFD100",
bg = "#F3F6FA",
fg = "#243746",
base_font = font_google("Roboto"),
heading_font = font_google("Inter")
),

  
# Header
titlePanel(
  title = div(
    icon("location-dot", style = htmltools::css(color="gold")),
    "Events @ UCLA",
    style = htmltools::css(
      color = "#2774AE",
      font_weight=1000
    )
  )
),
  
fluidRow(
  
# Event submission
  column(
    width = 3,
    
    h2("Submit an Event"),
    textOutput("preview"),
    
    h3("Selected Location"),
    textOutput("selected_location"),
    
    ## Event Name
    textInput("event_title", "Event Title", width = "100%"),
    
    ## Event Description
    textAreaInput("event_description", "Description",
                  rows = 3, width = "100%"),
    
    ## Category
    selectInput("event_category", "Type",
                choices = names(event_colors), width = "100%"),
    
    ## Date and Time
    dateInput("event_date", "Date", width = "100%"),
    
    fluidRow(
      column(6, selectInput("event_start", "Starts",
                            choices = time_choices,
                            selected = "12:00", width = "100%")),
      
      column(6, selectInput("event_end", "Ends",
                            choices = time_choices,
                            selected = "13:00", width = "100%"))
    ),
    
    ## Add a Button to Submit Event
    actionButton("submit_event", "Submit Event")
  ),
  
# Search, filters and map
  column(
    width = 9,
    
    h2("Explore Campus"),
    textOutput("event_count"),
    
    fluidRow(
      column(7, textInput("event_search", "Search events",
                          placeholder = "Search by title or description",
                          width = "100%")),
      
      column(5, shinyWidgets::pickerInput(
        "filter_category", "Filter by category",
        choices = names(event_colors),
        selected = names(event_colors),
        multiple = TRUE,
        width = "100%",
        options = shinyWidgets::pickerOptions(
          actionsBox = TRUE,
          selectedTextFormat = "count"
        )
      ))
    ),
    
    leafletOutput("ucla_map", height = "75vh")
  )
)
)
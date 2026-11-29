time_choices<-sprintf("%02d:00", 0:23)

ui <- fluidPage(
  theme = bs_theme(
    version = version_default(),
    bootswatch = "zephyr",
    primary = "lightblue",
    secondary = "gold",
    base_font = font_google("Roboto"),
    heading_font = font_google("Inter")
  ),
  titlePanel(
    title = div(
      icon("location-dot", style = htmltools::css(color="gold")),
      "Events @ UCLA",
      style = htmltools::css(
        color = "lightblue",
        font_weight=1000
      )
    )
  ),

  sidebarLayout(

    sidebarPanel(
      width = 4,
      h2("Submit an Event"),
      textOutput("preview"), ## Display the result

      h2("Selected Location"),
      textOutput("selected_location"),

      ## Event Name
      textInput("event_title", "Event Title"),

      ## Event Description
      textAreaInput("event_description","Description",rows=3),

      ## Category
      selectInput("event_category","Type",choices=c("Academic","Social","Sports & Fitness","Arts & Entertainment","Culture & Identity", "Health & Wellbeing", "Religious","Others")),

      ## Date and Time
      dateInput("event_date","Date"),
      selectInput("event_start","Starts",choices=time_choices, selected=format(Sys.time(), "%H:00")),
      selectInput("event_end","Ends",choices=time_choices, selected=format(Sys.time(), "%H:00")),

      ## Add a Button to Submit Event
      actionButton("submit_event","Submit Event")
    ),

    mainPanel(
      leafletOutput("ucla_map", height = "95vh")
    )
  )
)




server <- function(input, output, session) {
  selected_location <- reactiveVal(NULL)
  events_data = reactiveVal(get_events())
  
  ## Filter events by selected categories
  
  ## Filter events by category and keyword
  filtered_events <- reactive({
    
    current_events <- events_data()
    
    # Filter by selected categories
    current_events <- current_events[
      current_events$category %in% input$filter_category,
      ,
      drop = FALSE
    ]
    
    # Get the search keyword
    keyword <- input$event_search
    
    if (!is.null(keyword) && nzchar(trimws(keyword))) {
      
      keyword <- trimws(keyword)
      
      # Search event titles and descriptions
      matches <- grepl(
        keyword,
        current_events$title,
        ignore.case = TRUE,
        fixed = TRUE
      ) | grepl(
        keyword,
        current_events$description,
        ignore.case = TRUE,
        fixed = TRUE
      )
      
      current_events <- current_events[
        matches,
        ,
        drop = FALSE
      ]
    }
    
    return(current_events)
  })
  
  ## Display the number of matching events
  output$event_count <- renderText({
    paste(
      "Showing",
      nrow(filtered_events()),
      "of",
      nrow(events_data()),
      "events"
    )
  })
  
  
  ## Render the base map with legend
  output$ucla_map <- renderLeaflet({
    add_event_legend(map)
  })
  
  ## Update event markers when filters or event data change
  observe({
    
    current_events <- filtered_events()
    
    proxy <- leafletProxy("ucla_map") |>
      clearGroup("existing_events")
    
    add_event_markers(proxy, current_events)
  })
  

  ## Create a new event pin 
  observeEvent(input$ucla_map_click, {
    
  click <- input$ucla_map_click ## Get the clicked location

    selected_location(click)

    ##Create a red pin icon.
    pin_icon <- makeAwesomeIcon(
      icon = "circle",
      library = "fa",
      markerColor = "red",
      iconColor = "darkred"
    )

    ## Update the map.
    leafletProxy("ucla_map") |>
      clearGroup("draft_pin") |>
      addAwesomeMarkers(
        lng = click$lng,
        lat = click$lat,
        icon = pin_icon,
        group = "draft_pin",
        popup = "What are you planning here?"
      )
  })

  ## Identify the existing events
  observeEvent(input$ucla_map_marker_click,{
    click<-input$ucla_map_marker_click
    
    if(is.null(click$id)){
      return()
    }
    selected_event<-events_data()[paste0("event_", events_data()$event_id) == click$id,]
    print (selected_event)
  })
  
  output$selected_location <- renderText({
    loc <- selected_location()
    if (is.null(loc)) {
      return("Click anywhere on the map.")
    }
    sprintf("Latitude: %.5f, Longitude: %.5f",loc$lat,loc$lng)
  })
  
  ## Submit Event
  observeEvent(input$submit_event, {
    ## Check validity: The event title should not be empty
    title<- trimws(input$event_title)
    if (!nzchar(title)) {
      showNotification(
        "Please enter an event.",
        type = "error"
      )
      return()
    }

    ## Check validity: Date should not be empty
    if (is.null(input$event_date) ||
        is.na(input$event_date)) {
      showNotification(
        "Please select a date.",
        type = "error"
      )
      return()
    }

    ## Check validity: End time is later than start time
    if (input$event_end <= input$event_start) {
      showNotification(
        "End time must be after start time.",
        type = "error"
      )
      return()
    }
    
    ## Check validity: Location must be chosen
    if(is.null(selected_location())){
      showNotification("Please choose a location for this event.", type = "error")
      return()
    }

    loc = selected_location()
    
    add_event( #add event to Supabase
      title       = title,
      description = input$event_description,
      category    = input$event_category,
      date        = input$event_date,
      start_time  = input$event_start,
      end_time    = input$event_end,
      lat         = loc$lat,
      lng         = loc$lng
    )
    
    events_data(get_events()) #updates map
    
    # Remove the temporary event pin
    leafletProxy("ucla_map") |>
      clearGroup("draft_pin")
    
    selected_location(NULL) #clear location for next event
    showNotification(paste("Event saved:", title), type = "message")
  })
}


# Generate time choices at 15-minute intervals
time_choices <- sprintf(
  "%02d:%02d",
  rep(0:23, each = 4),
  rep(c(0, 15, 30, 45), times = 24)
)

ui <- fluidPage(
  
  # UCLA theme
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
  
  # Custom CSS styles
  tags$head(
    tags$style(HTML("
      body {
        background-color: #F3F6FA;
        color: #243746;
        font-size: 14px;
      }

      .container-fluid {
        padding: 0 20px 16px;
      }

      /* UCLA header */
      .ucla-header {
        background: #2774AE;
        color: white;
        padding: 18px 26px;
        margin: 0 -20px 18px;
        display: flex;
        align-items: center;
        gap: 16px;
        border-bottom: 4px solid #FFD100;
      }

      .header-icon {
        color: #FFD100;
        font-size: 30px;
      }

      .header-title {
        font-size: 26px;
        font-weight: 700;
        letter-spacing: -0.5px;
        margin: 0;
        color: white;
      }

      .header-subtitle {
        font-size: 13px;
        color: #DCECF7;
        margin-top: 3px;
      }

      /* White cards */
      .app-card {
        background: white;
        padding: 18px;
        border: 1px solid #E2E8F0;
        border-radius: 14px;
        box-shadow: 0 3px 12px rgba(39, 116, 174, 0.06);
        margin-bottom: 12px;
      }

      .app-card h3 {
        color: #2774AE;
        font-size: 21px;
        font-weight: 700;
        margin-top: 0;
        margin-bottom: 6px;
      }

      .section-subtitle {
        font-size: 12px;
        color: #64748B;
        margin-bottom: 15px;
      }

      /* Selected location panel */
      .location-card {
        background: #EDF5FC;
        border: 1px solid #D6E7F5;
        border-left: 4px solid #2774AE;
        border-radius: 8px;
        padding: 12px;
        margin-bottom: 16px;
      }

      .location-heading {
        color: #2774AE;
        font-size: 13px;
        font-weight: 600;
        margin-bottom: 6px;
      }

      #selected_location {
        color: #526B80;
        font-size: 12px;
        overflow-wrap: anywhere;
      }

      #preview {
        color: #2774AE;
        font-size: 12px;
        overflow-wrap: anywhere;
      }

      /* Form inputs */
      .form-group {
        margin-bottom: 12px;
      }

      .control-label {
        font-size: 13px;
        font-weight: 600;
        color: #34495E;
        margin-bottom: 5px;
      }

      .form-control,
      .form-select,
      .selectize-input,
      .bootstrap-select > .dropdown-toggle {
        border: 1px solid #DCE3EA;
        border-radius: 8px !important;
        min-height: 38px;
        box-shadow: none;
        font-size: 13px;
      }

      .form-control:focus {
        border-color: #2774AE;
        box-shadow: 0 0 0 3px rgba(39, 116, 174, 0.12);
      }

      /* Publish button */
      #submit_event {
        background: #FFD100;
        color: #173D58;
        border: none;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 700;
        width: 100%;
        padding: 11px;
        margin-top: 6px;
      }

      #submit_event:hover {
        background: #F2C500;
      }

      /* Explore toolbar */
      .explore-card {
        padding: 14px 18px 8px;
      }

      .explore-heading {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 6px;
        margin-bottom: 10px;
      }

      #event_count {
        color: #64748B;
        font-size: 12px;
        background: #F1F5F9;
        padding: 5px 10px;
        border-radius: 20px;
      }

      /* Map container */
      .map-card {
        background: white;
        border: 1px solid #E2E8F0;
        border-radius: 14px;
        padding: 4px;
        box-shadow: 0 3px 12px rgba(39, 116, 174, 0.06);
      }

      #ucla_map {
        border-radius: 10px;
      }

      /* Map legend */
      .leaflet-control.legend {
        background: rgba(255, 255, 255, 0.96);
        padding: 12px 14px;
        border-radius: 10px;
        box-shadow: 0 2px 12px rgba(0, 0, 0, 0.12);
        font-size: 12px;
        line-height: 19px;
        color: #34495E;
      }

      /* Event popup */
      .leaflet-popup-content-wrapper {
        border-radius: 12px;
      }

      .leaflet-popup-content h3 {
        color: #2774AE;
        font-size: 17px;
        font-weight: 700;
        margin-top: 0;
      }

      /* Responsive layout */
      @media (max-width: 767px) {
        .ucla-header {
          padding: 14px 20px;
        }

        .header-title {
          font-size: 22px;
        }

        .app-card {
          padding: 14px;
        }
      }
    "))
  ),
  
  # Header
  div(
    class = "ucla-header",
    
    div(
      class = "header-icon",
      icon("location-dot")
    ),
    
    div(
      div(
        class = "header-title",
        "Events @ UCLA"
      ),
      div(
        class = "header-subtitle",
        "Discover what's happening on campus"
      )
    )
  ),
  
  # Main layout
  fluidRow(
    
    # Left panel: event submission
    column(
      width = 3,
      
      div(
        class = "app-card",
        
        h3("Create an Event"),
        
        div(
          class = "section-subtitle",
          "Share what's happening on campus."
        ),
        
        # Selected location
        div(
          class = "location-card",
          
          div(
            class = "location-heading",
            icon("map-marker-alt"),
            " Event Location"
          ),
          
          textOutput("selected_location")
        ),
        
        # Event title
        textInput(
          "event_title",
          "Event Title",
          placeholder = "Enter event title",
          width = "100%"
        ),
        
        # Event description
        textAreaInput(
          "event_description",
          "Description",
          placeholder = "Tell us more about the event...",
          rows = 3,
          width = "100%"
        ),
        
        # Event category
        selectInput(
          "event_category",
          "Category",
          choices = names(event_colors),
          width = "100%"
        ),
        
        # Event date
        dateInput(
          "event_date",
          "Date",
          width = "100%"
        ),
        
        
        # Start and end times
        fluidRow(
          column(
            width = 6,
            selectInput(
              "event_start",
              "Starts",
              choices = time_choices,
              selected = "12:00",
              width = "100%"
            )
          ),
          
          column(
            width = 6,
            selectInput(
              "event_end",
              "Ends",
              choices = time_choices,
              selected = "13:00",
              width = "100%"
            )
          )
        ),
        
        
        # Event preview
        textOutput("preview"),
        
        # Submit button
        actionButton(
          "submit_event",
          "Publish Event",
          icon = icon("plus")
        )
      )
    ),
    
    # Right panel: event discovery and map
    column(
      width = 9,
      
      div(
        class = "app-card explore-card",
        
        div(
          class = "explore-heading",
          h3("Explore Campus"),
          textOutput("event_count")
        ),
        
        # Search and filter
        fluidRow(
          
          column(
            width = 7,
            
            textInput(
              inputId = "event_search",
              label = "Search events",
              placeholder = "Search by title or description...",
              width = "100%"
            )
          ),
          
          column(
            width = 5,
            
            shinyWidgets::pickerInput(
              inputId = "filter_category",
              label = "Filter by category",
              choices = names(event_colors),
              selected = names(event_colors),
              multiple = TRUE,
              width = "100%",
              options = shinyWidgets::pickerOptions(
                actionsBox = TRUE,
                selectedTextFormat = "count",
                countSelectedText = "{0} of {1} categories",
                selectAllText = "Select All",
                deselectAllText = "Deselect All",
                noneSelectedText = "No categories selected"
              )
            )
          )
        )
      ),
      
      # Campus map
      div(
        class = "map-card",
        
        leafletOutput(
          "ucla_map",
          height = "75vh"
        )
      )
    )
  )
)

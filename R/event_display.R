
# Sample events for local development
events <- data.frame(
  
  event_id = c(1, 2, 3),
  
  title = c(
    "Basketball Pickup",
    "Study Group",
    "Club Fundraiser"
  ),
  
  description = c(
    "Join us for a basketball game!",
    "Prepare for finals together.",
    "Come support our student club."
  ),
  
  category = c(
    "Sports & Fitness",
    "Academic",
    "Social"
  ),
  
  lat = c(34.0735, 34.0717, 34.0705),
  lng = c(-118.4520, -118.4422, -118.4445),
  
  date = as.Date(rep("2026-12-01", 3)),
  
  start_time = c("16:00", "14:00", "12:00"),
  end_time = c("18:00", "16:00", "15:00")
)

# Colors for each event category
event_colors <- c(
  "Academic" = "blue",
  "Social" = "purple",
  "Sports & Fitness" = "green",
  "Arts & Entertainment" = "orange",
  "Culture & Identity" = "pink",
  "Health & Wellbeing" = "cadetblue",
  "Religious" = "beige",
  "Others" = "gray"
)

# Corresponding legend colors
event_legend_colors <- c(
  "Academic" = "#38AADD",
  "Social" = "#D252B9",
  "Sports & Fitness" = "#72AF26",
  "Arts & Entertainment" = "#F69730",
  "Culture & Identity" = "#FF91EA",
  "Health & Wellbeing" = "#436978",
  "Religious" = "#FFCB92",
  "Others" = "#A3A3A3"
)


# Generate a complete popup 
create_event_popup <- function(events) {
  
  paste0(
    "<h3>", htmltools::htmlEscape(events$title), "</h3>",
    
    "<b>Category:</b> ", 
    htmltools::htmlEscape(events$category), "<br>",
    
    "<b>Date:</b> ", events$date, "<br>",
    
    "<b>Time:</b> ", events$start_time," - ", events$end_time, "<br>",
    
    "<b>Description:</b><br>",
    htmltools::htmlEscape(events$description),
    
    # Opens a link on Google Maps (for tracking)
    "<div style='font-size:13px;'>",
    "<a href='https://www.google.com/maps/dir/?api=1&destination=",
    events$lat, ",", events$lng,
    "' target='_blank' style='color:blue;'>Open in Google Maps</a>",
    "</div>"
  )
}


# Add category-specific markers to map
add_event_markers <- function(map, events) {
  
  if (nrow(events) == 0) {
    return(map)
  }
  
  # Match marker colors to event categories
  marker_colors <- unname(
    event_colors[as.character(events$category)]
  )
  marker_colors[is.na(marker_colors)] <- "gray"
  
  event_icons <- awesomeIcons(
    icon = "circle",
    library = "fa",
    markerColor = marker_colors,
    iconColor = "white"
  )
  
  map <- addAwesomeMarkers(
    map,
    data = events,
    lng = ~lng,
    lat = ~lat,
    layerId = ~paste0("event_", event_id),
    group = "existing_events",
    label = ~title,
    popup = create_event_popup(events),
    icon = event_icons
  )
  
  return(map)
}

# Add a legend for event categories
add_event_legend <- function(map) {
  addLegend(
    map,
    position = "bottomright",
    colors = unname(event_legend_colors[names(event_colors)]),
    labels = names(event_colors),
    title = "Event Categories",
    opacity = 1,
    layerId = "event_legend"
  )
}


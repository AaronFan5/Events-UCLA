# This is the test dataframe. This would be replaced once we have backend database, 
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
  
  category = c("Sports & Fitness","Academic","Social"),
  
  lat = c(34.0735, 34.0717, 34.0705),
  lng = c(-118.4520, -118.4422, -118.4445),
  
  date = as.Date(rep("2026-12-01", 3)),
  
  start_time = c("16:00", "14:00", "12:00"),
  end_time = c("18:00", "16:00", "15:00")
)

## Generate a complete popup 
create_event_popup <- function(events) {
  
  paste0(
    "<h3>", htmltools::htmlEscape(events$title), "</h3>",
    
    "<b>Category:</b> ", 
    htmltools::htmlEscape(events$category), "<br>",
    
    "<b>Date:</b> ", events$date, "<br>",
    
    "<b>Time:</b> ", events$start_time," - ", events$end_time, "<br>",
    
    "<b>Description:</b><br>",
    htmltools::htmlEscape(events$description)
  )
}

## Turn the events in Supabase to pins on map 

## Assign colors to event categories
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

## Turn events into colored pins on the map
add_event_markers <- function(map, events) {
  
  if (nrow(events) == 0) {
    return(map)
  }
  
  # Assign a color to each event
  marker_colors <- unname(
    event_colors[as.character(events$category)]
  )
  
  # Use gray for unrecognized categories
  marker_colors[is.na(marker_colors)] <- "gray"
  
  # Create colored marker icons
  event_icons <- leaflet::awesomeIcons(
    icon = "map-marker",
    library = "fa",
    markerColor = marker_colors,
    iconColor = "white"
  )
  
  # Add event markers to the map
  map <- leaflet::addAwesomeMarkers(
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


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

# Marker colors by event category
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

# Unique icons by event category
event_symbols <- c(
  "Academic" = "graduation-cap",
  "Social" = "users",
  "Sports & Fitness" = "trophy",
  "Arts & Entertainment" = "music",
  "Culture & Identity" = "globe",
  "Health & Wellbeing" = "heartbeat",
  "Religious" = "book",
  "Others" = "ellipsis-h"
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

# Generate event information popup
create_event_popup <- function(events) {
  
  paste0(
    
    "<div style='min-width:200px;'>",
    
    "<h3 style='color:#2774AE;margin-bottom:8px;'>",
    htmltools::htmlEscape(events$title),
    "</h3>",
    
    "<div style='display:inline-block;",
    "background:#EDF5FC;color:#2774AE;",
    "padding:4px 9px;border-radius:12px;",
    "font-size:11px;margin-bottom:10px;'>",
    htmltools::htmlEscape(events$category),
    "</div>",
    
    "<div style='font-size:13px;",
    "color:#526B80;line-height:1.7;'>",
    
    "<b>Date:</b> ",
    events$date,
    "<br>",
    
    "<b>Time:</b> ",
    events$start_time,
    " - ",
    events$end_time,
    
    "</div>",
    
    "<hr style='border:0;",
    "border-top:1px solid #E2E8F0;",
    "margin:10px 0;'>",
    
    "<div style='font-size:13px;",
    "color:#34495E;line-height:1.5;'>",
    
    htmltools::htmlEscape(events$description),
    
    "</div>",
    
    # Opens a link on Google Maps (for tracking)
    "<div style='font-size:13px;'>",
    "<a href='https://www.google.com/maps/dir/?api=1&destination=",
    events$lat, ",", events$lng,
    "' target='_blank' style='color:blue;'>Open in Google Maps</a>",
    "</div>",
    
    "</div>"
  )
}

# Add category-specific markers to map
add_event_markers <- function(map, events) {
  
  if (nrow(events) == 0) {
    return(map)
  }
  
  categories <- as.character(events$category)
  
  # Match colors to categories
  marker_colors <- unname(
    event_colors[categories]
  )
  
  # Match icons to categories
  marker_symbols <- unname(
    event_symbols[categories]
  )
  
  # Fallback for unknown categories
  marker_colors[is.na(marker_colors)] <- "gray"
  marker_symbols[is.na(marker_symbols)] <- "map-marker"
  
  # Create marker icons
  event_icons <- leaflet::awesomeIcons(
    icon = marker_symbols,
    library = "fa",
    markerColor = marker_colors,
    iconColor = "white"
  )
  
  # Add markers with event information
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

# Add event category legend
add_event_legend <- function(map) {
  
  leaflet::addLegend(
    map,
    position = "bottomright",
    colors = unname(
      event_legend_colors[names(event_colors)]
    ),
    labels = names(event_colors),
    title = "Event Categories",
    opacity = 1,
    layerId = "event_legend"
  )
}


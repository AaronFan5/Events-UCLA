library(DBI)

connect_db <- function() { #connect to Supabase
  dbConnect(
    RPostgres::Postgres(),
    host     = Sys.getenv("SUPABASE_HOST"),
    port     = Sys.getenv("SUPABASE_PORT"),
    dbname   = Sys.getenv("SUPABASE_DB"),
    user     = Sys.getenv("SUPABASE_USER"),
    password = Sys.getenv("SUPABASE_PASSWORD")
  )
}

get_events = function(){ #get data from Supabase
  db = connect_db()
  events = dbReadTable(db, "events")
  dbDisconnect(db)
  
  filter(events, date>=today("America/Los_Angeles"))#filters expired dates so they don't show up
}

add_event = function(title, description, category, date, start_time, end_time, lat, lng){ #add an event
  db = connect_db()
  latest = dbReadTable(db, "events") #get latest for indexing
  
  new = data.frame( #create new event
    event_id = nrow(latest) + 1, #indexes to one after latest event
    title = title,
    description = description,
    category = category,
    date = as.Date(date),
    start_time = start_time,
    end_time = end_time,
    lat = lat,
    lng = lng
  )
  
  dbAppendTable(db, "events", new) #add new event
  dbDisconnect(db)
}


Deployed to [https://aaronfan.shinyapps.io/events-ucla/](url)

Project Overview:

Campus events are usually advertised across club Instagram accounts, GroupMe and Discord chats, and flyers on Bruin Walk, which makes it difficult for students to keep track of everything happening around them. Our team developed Events @ UCLA using an interactive web application in R shiny that tries to bring event discovery and sharing together on one map. 

Students can explore upcoming events directly on a campus map. They can locate themselves using GPS and find activities around them that match their interests, either by searching for a keyword or browsing through categories. Clicking on an event marker on the map shows the event details along with a link to directions on Google map. Students can also create/share their own events by selecting a location on the map and entering event information. Once published, the events appear on the map for everyone to see. 

We built the app in R shiny, used Leaflet to show campus and event markers, and stored published events in a Supabase database. Ultimately, we hope to create a student-driven platform that lowers the barriers to finding activities in UCLA and encourages greater participation in campus life.  

Application Development and Implementation 

2.1 Event Submission Form (Eric) 
To allow users to create their own events, we developed an interactive submission form alongside the map using Shiny. Functions such as textInput(), textAreaInput(), selectInput(), and dateInput() allow users to specify the event's title, description, category, date, and time. Users select start and end times in 15-minute increments.

To choose a location, users click anywhere on the map. We use Leaflet's observeEvent() to store  the selected coordinates, and a red pin (created using makeAwesomeIcon()) appears wherever the user is clicking. If the user selects another location, we remove the previous pin. When a user clicks “Publish Event,” the app checks if the event is valid( i.e. that it has a title, date, and location, and that the end time is after the start). After saving the event to Supabase, the app refreshes the map and removes the red draft pin.

To improve the visual design, we customized the UI to be blue and yellow (UCLA colors!). 


2.2 Event Visualization: View Existing Events 
We created the campus map with leaflet() and used addTiles() to load the base map showing streets and buildings. We used setView() to center the map on UCLA at a starting zoom level of 15.4. The function setMaxBounds() limits how far users can pan around Westwood and UCLA, and minZoom limits how far they can zoom out. We chose a greyscale background so that building names would still be easy to read and the pins would stand out. When a user pans or zooms, the app uses the same filter on newly loaded map tiles.

Events that have already been submitted and stored in Supabase are presented as color coded pins using the addAwesomeMarkers() in Leaflet, which adds a layer of markers on the original map. Past events are filtered by date. When a user clicks a marker, a popup shows the event's details. To do this, we pass HTML to the popup argument of addAwesomeMarkers(), which displays the stored information, such as the event's title and date. Thus users can browse different events created on the map (shown in the left figure). The map markers and event count update as users change their search or filters. Each event category has its own color, and the legend shows which color is assigned to each category. As more events are added, a future version could include an event list or preview panel next to the map.


2.3 Enhanced Event Discovery
We added a GPS location control using addcontrol() from the leaflet.extra packages so students can easily find nearby events. Once a user grants permission, their current position appears on the map. Each event popup also contains a Google Maps link, created by combining the events’ latitude and longitude with a URL via paste0().
Users can also narrow down event options through keyword research and category filtering. These features are implemented using the string manipulation and logical indexing techniques covered in class. The search feature paired tolower() with grepl() to match keywords in event titles and descriptions, while category filtering uses the %in% operator to check whether each event belongs to the selected categories.


2.4 Event Storage: Supabase
In order to have live data, we connected the app to Supabase, which serves as a PostgreSQL cloud server. We use the DBI and RPostgres packages in order to implement this, and we stored the connection details into a .Renviron file to establish a secure connection between the server and Supabase. 
For the actual implementation, we formatted the events into a table that contains event ID, title, description, category, latitude, longitude, date, start, and end times. Thus, when the app is used, this data is sent as a packet to the Supabase, and it can also call these values from Supabase when needed. Then, in data.R, the function connect_db() connects to the Supabase, get_events() reads the table and filters out expired events, and add_event() saves a new event to the Supabase.

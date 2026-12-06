#' @title geothermal_map
#' @description A function that creates an interactive map of the Smith Geothermal Project.
#' @import leaflet
#' @returns An interactive map of the Smith College Geothermal Project
#' @examples
#' \dontrun{
#' geothermal_map()
#' }
#' 
geothermal_map <- function() {
  #create an interactive map of smith college geothermal project
  library(leaflet)
  smith_geothermal_sf <- smith_college_sf |>
    dplyr::select(RefName, geometry) |>
    dplyr::right_join(schedule_clean, dplyr::join_by(RefName == building))
  
  leaflet(width = "100%") |>
    setView(lng = -72.6407, lat = 42.316, zoom = 15) |>
    addProviderTiles(providers$Esri.WorldGrayCanvas) |>
    addPolygons(data = smith_geothermal_sf,
                popup = ~paste0(smith_geothermal_sf$RefName, "\n",
                                smith_geothermal_sf$spaces, "\n", 
                                smith_geothermal_sf$system, "\n",
                                smith_geothermal_sf$start, " - ", smith_geothermal_sf$end))
}
#' @title title
#' @description description
#' @details if needed
#' @import leaflet
#' @returns description
#' @examples
#' # example code
#' 
geothermal_map <- function() {
  #create an interactive map of smith college geothermal project
  requireNamespace(leaflet)
  smith_geothermal_sf <- smith_college_sf |>
    dplyr::select(RefName, geometry) |>
    dplyr::right_join(schedule_clean, dplyr::join_by(RefName == building))
  
  leaflet(width = "100%") |>
    setView(lng = -72.63842, lat = 42.31835, zoom = 15) |>
    addProviderTiles(providers$Esri.WorldGrayCanvas) |>
    addPolygons(data = smith_geothermal_sf)
}
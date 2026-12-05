#' @title title
#' @description description
#' @details if needed
#' @import leaflet
#' @param date description
#' @returns description
#' @examples
#' # example code
#' 
geothermal_map <- function() {
  #create an interactive map of smith college geothermal project
  library(leaflet)
  smith_buildings <- smith_college_sf |>
    ggplot2::ggplot() + 
    ggplot2::geom_sf()
  smith_map <- leaflet(width = "100%") |> 
    setView(lng = -72.63842, lat = 42.31815, zoom = 15) |> 
    addProviderTiles(providers$Esri.WorldGrayCanvas)
}
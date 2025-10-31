library(httr)
library(jsonlite)
library(dplyr)

fetch_worldbank_data <- function(indicator_id) {
  
  url_meta <- paste0(
    "http://api.worldbank.org/v2/country/all/indicator/",
    indicator_id,
    "?format=json&per_page=1000"
  )
  
  response_meta <- GET(url_meta)
  parsed_meta <- fromJSON(content(response_meta, "text", encoding = "UTF-8"), flatten = TRUE)
  total_pages <- parsed_meta[[1]]$pages
  
  all_data_list <- lapply(1:total_pages, function(page) {
    url_page <- paste0(
      "http://api.worldbank.org/v2/country/all/indicator/",
      indicator_id,
      "?format=json&per_page=1000&page=",
      page
    )
    
    response_page <- GET(url_page)
    
    Sys.sleep(0.1) 
    
    if (status_code(response_page) == 200) {
      parsed_page <- fromJSON(content(response_page, "text", encoding = "UTF-8"), flatten = TRUE)
      return(parsed_page[[2]])
    } else {
      return(NULL)
    }
  })
  
  complete_data <- bind_rows(all_data_list[sapply(all_data_list, Negate(is.null))])
  
  return(complete_data)
}

gdp_data <- fetch_worldbank_data("NY.GDP.PCAP.CD")
life_exp_data <- fetch_worldbank_data("SP.DYN.LE00.IN")
pop_data <- fetch_worldbank_data("SP.POP.TOTL")

save(gdp_data, life_exp_data, pop_data, file = "world_bank_data.RData")
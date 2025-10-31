# Global Development Dashboard

An interactive R Shiny web application that visualizes global development indicators from the World Bank API. This dashboard allows users to explore and compare key economic and social indicators across countries and over time.

## Features

- **Interactive Data Visualization**: Compare multiple countries simultaneously with dynamic time series charts
- **Multiple Indicators**: Visualize three key development indicators:
  - GDP per Capita
  - Life Expectancy
  - Population
- **Historical Data**: Explore trends from 1970 to 2022
- **User-Friendly Interface**: Clean, responsive design with intuitive controls
- **Real-time Interactivity**: Powered by Plotly for interactive charts with hover tooltips

## Prerequisites

Before running this application, ensure you have the following installed:

- R (version 4.0 or higher recommended)
- RStudio (optional, but recommended for development)

### Required R Packages

The application requires the following R packages:

```r
# Shiny and UI
shiny
shinythemes

# Data manipulation
dplyr
tidyr

# Visualization
ggplot2
plotly

# Data fetching (for data refresh)
httr
jsonlite
```

## Installation

1. Clone this repository:
```bash
git clone https://github.com/yuvinraja/global-dashboard.git
cd global-dashboard
```

2. Install required R packages:
```r
install.packages(c("shiny", "shinythemes", "dplyr", "tidyr", "ggplot2", "plotly", "httr", "jsonlite"))
```

3. (Optional) If you want to refresh the data, run the data fetching and cleaning scripts:
```r
source("fetch_data.R")   # Fetches data from World Bank API
source("clean_data.R")   # Cleans and processes the data
```

## Usage

### Running the Application

1. Open R or RStudio

2. Set the working directory to the project folder:
```r
setwd("path/to/global-dashboard")
```

3. Run the Shiny app:
```r
shiny::runApp("app.R")
```

Alternatively, in RStudio, you can simply open `app.R` and click the "Run App" button.

### Using the Dashboard

1. **Select Countries**: Use the dropdown menu to select one or more countries for comparison (default: India, China, United States, Pakistan)

2. **Choose Indicator**: Select which indicator you want to visualize:
   - GDP per Capita (in current US$)
   - Life Expectancy (at birth, total years)
   - Population (total)

3. **Interact with Charts**: Hover over data points to see detailed information, zoom in/out, and use other Plotly interactive features

## Data Source

All data is sourced from the [World Bank Open Data API](https://data.worldbank.org/):

- **GDP per Capita**: Indicator code `NY.GDP.PCAP.CD`
- **Life Expectancy**: Indicator code `SP.DYN.LE00.IN`
- **Population**: Indicator code `SP.POP.TOTL`

Data is filtered to include only country-level data (excludes regional aggregates) from 1970 to 2022.

## Project Structure

```
global-dashboard/
├── app.R                      # Main Shiny application (UI and server)
├── fetch_data.R               # Script to fetch data from World Bank API
├── clean_data.R               # Script to clean and process raw data
├── master_data_clean.RData    # Processed data used by the app
├── world_bank_data.RData      # Raw data from World Bank API
├── InteractiveDashboard.Rproj # RStudio project file
├── .gitignore                 # Git ignore file
└── README.md                  # This file
```

### File Descriptions

- **app.R**: Contains the Shiny UI and server logic for the interactive dashboard
- **fetch_data.R**: Fetches raw data from World Bank API and saves it to `world_bank_data.RData`
- **clean_data.R**: Processes raw data, filters countries, and creates the master dataset
- **master_data_clean.RData**: Pre-processed data loaded by the app (ready to use)

## Data Refresh

The repository includes pre-processed data files that are ready to use. If you want to refresh the data with the latest information from the World Bank:

1. Run the fetch script (this may take several minutes):
```r
source("fetch_data.R")
```

2. Run the cleaning script:
```r
source("clean_data.R")
```

3. Restart the Shiny app to use the updated data

**Note**: The fetch script includes a small delay between API requests to respect rate limits.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is open source and available under the MIT License.

## Acknowledgments

- Data provided by [The World Bank](https://data.worldbank.org/)
- Built with [R Shiny](https://shiny.rstudio.com/)
- Theme by [shinythemes](https://rstudio.github.io/shinythemes/)

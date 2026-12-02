# Interactive Dashboard for USACE - Wilmington District National Wetland Permit Explorer
# Worklog Here: https://docs.google.com/document/d/1BXOXjMkHLd1l80pvFHSonl3nL4-Dapz4TDz0KkPx6Bk/edit?usp=sharing
# Created for Environmental Policy Innovation Center
# Created by Elizabeth Miles-Flynn and Madison Glenn on 12-02-2026

# Load packages
library(shiny)
library(shinydashboard)
library(shinydashboardPlus)

library(leaflet)
library(leaflet.extras)
library(plotly)
library(tidyverse)
library(highcharter)
library(highr)
library(gt)
library(sf)
library(terra)
library(here)
library(htmltools)
library(readxl)
library(DT)
library(bslib)

###########################
##### DATA PREPARATION ####
###########################

# -------------------------
# Initial Step: Read Data
# -------------------------

# Check working directory
#setwd()
getwd()

# Load CSV file from personal desktop folder into R
clean_orm_Wilmington <- read.csv("C:/Duke_MEM_MP_2026_2027_CWA_Data_Viz/clean1625_Wilmington.csv")

# Filter for last wetland permit reporting period (2021-2025) to reflect updates from ORM SOP 2021
NC_post_2021 <- clean_orm_Wilmington %>%
  filter(fiscal_year %in% c(2021, 2022, 2023, 2024, 2025))

#Remove Section 10-only permits from data set
NC_post_2021 <- NC_post_2021 |>
  filter(grepl("Section 103|Section 404|Section 10/404|Section 10/103|Section 10/404/103", permit_authority))

# Filter more columns
NC_post2021 <- NC_post_2021 %>%
  select(
    da_number,
    action,
    action_type,
    pnn,
    permit_authority,
    compensatory_mitigation_rqd,
    cowardin_name,
    mitigation_permittee_rsp,
    end_date,
    federally_complete_date,
    proj_latitude,
    proj_longitude,
    impact_duration,
    impact_perm_loss,
    impact_type,
    waters_latitude,
    waters_longitude,
    auth_fill_acres,
    auth_struc_acres,
    auth_drg_fill_acres,
    auth_drg_remvl_acres,
    mit_req_acres,
    fiscal_year,
    county,
    resource_type
  )

NC_waters <- NC_post2021 %>%
  filter(!is.na(waters_longitude),
         !is.na(waters_latitude)) %>%
  st_as_sf(
    coords = c("waters_longitude", "waters_latitude"),
    crs = 4269)

NC_waters <- NC_waters %>%
  mutate(
    impact_types = case_when(
      impact_type == "Conversion of waters type (forested wetland to emergent wetland, stream to lake)" ~
        "Conversion of waters type",
      
      impact_type == "Dredging (Section 10)" ~
        "Dredging",
      
      impact_type == "Excavation associated with the discharge of dredged or fill material" ~
        "Excavation",
      
      impact_type == "Other (Aquaculture, Work, Aerial or Submarine cable crossings)" ~
        "Other",
      
      impact_type == "Removal (Sec 10 structures)" ~
        "Structure (to remove)",
      
      impact_type == "Structure (Sec 10 only)" ~
        "Structure (to build)",
      
      impact_type == "Transport of dredged material (Sec 103)" ~
        "Dredged material transport",
      
      impact_type == "Work (non-fill, Section 10)" ~
        "Other",
      
      impact_type == "" ~
        "Unknown",
      
      is.na(impact_type) ~
        "Unknown",
      
      TRUE ~ impact_type
    )
  )

# Load county and HUC8 boundaries from repository Data folder
# Transform to WGS84 (EPSG:4326) for Leaflet
NC_county <- vect(
  here("Data", "NC_County_Boundary", "County_Boundary.shp")) %>%
  st_as_sf() %>%
  st_transform(4326)

NC_HUC8 <- vect(
  here("Data", "NC_HUC_8_Boundary", "NC_HUC_8.shp")) %>%
  st_as_sf() %>%
  st_transform(4326)

NC_waters <- st_transform(NC_waters, 4326)

#Adjust display names of variables. Will be overridden by labs()
#var_label(NC_post_2021) -> list(original name = "new name", etc.) for more than one variable
library(labelled)
var_label(NC_post_2021$pnn) <- 
  "NWP Number"

# -------------------------
# Page 1: PERMIT LOCATIONS BY ACTION TYPE
# -------------------------
pal_action <- colorFactor(
  palette = "Set1",
  domain = sort(
    unique(
      na.omit(NC_waters$impact_types))))

# -------------------------
# Page 2: PNN Type Map by Watershed
# -------------------------

# Spatially join projects to watersheds
permits_huc8 <- st_join(
  NC_waters,
  NC_HUC8,
  left = FALSE)

# Count unique PNNs per watershed
huc8_pnn_counts <- permits_huc8 %>%
  st_drop_geometry() %>%
  filter(!is.na(HUC_8)) %>%
  group_by(HUC_8) %>%
  summarise(
    pnn_count = n_distinct(pnn),
    .groups = "drop")

# Join counts back to watershed polygons
NC_HUC8_map <- NC_HUC8 %>%
  left_join(
    huc8_pnn_counts,
    by = "HUC_8")

# Replace missing values
NC_HUC8_map$pnn_count[
  is.na(NC_HUC8_map$pnn_count)] <- 0

# Palette
pal_pnn2 <- colorNumeric(
  palette = "viridis",
  domain = NC_HUC8_map$pnn_count
)




# Filter for NNL Permanent impact only
NC_waters <- NC_waters %>% mutate(
  cowardin_code = trimws(sub("-.*", "", cowardin_name)))

NC_LOSS <- NC_waters %>%
  filter(
    action == "Impact",
    impact_duration == "Permanent",
    impact_type %in% c(
      "Discharge of fill material",
      "Discharge of dredged material"))
# Replication of permanent losses includes excavation

NC_Wetland <- NC_waters %>%
  filter(action == "Impact",
         impact_duration == "Permanent",
         impact_type %in% c(
           "Discharge of fill material",
           "Discharge of dredged material"),
    cowardin_code %in% c("RP", "EM", "SS", "FO", "P", "M2", "E2", "M1", "E1", "L") |
      resource_type %in% c(
        "Non-Tidal Wetland",
        "Tidal Wetland",
        "Lake",
        "Pond",
        "Harbor/Ocean"))

NC_Stream <- NC_waters %>%
  filter(action == "Impact",
         impact_duration == "Permanent",
         impact_type %in% c(
           "Discharge of fill material",
           "Discharge of dredged material"),
    cowardin_code == "R" |
      resource_type == "River/Stream")

NC_GAIN <- NC_waters %>%
  filter(impact_type == "Ecological restoration" )
           
           
           
           
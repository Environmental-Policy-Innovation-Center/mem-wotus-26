# Interactive Dashboard for USACE - Wilmington District National Wetland Permit Explorer
# Worklog Here: https://docs.google.com/document/d/1BXOXjMkHLd1l80pvFHSonl3nL4-Dapz4TDz0KkPx6Bk/edit?usp=sharing
# Created for Environmental Policy Innovation Center
# Created by Elizabeth Miles-Flynn and Madison Glenn on 12-02-2026

##############
##### UI #####
##############

# Create Page
ui <- dashboardPage(

  # ==================================================
  # Create Top Banner Header
  # ==================================================
  header = dashboardHeader(
    # Replace default title with custom HTML
    title = tags$div(
      # Use CSS flexbox to arrange items horizontally
      style = "
        display: flex;
        align-items: center;
        width: 100%;
      ",
      # --------------------------------------------------
      # Header logos (left-side)
      # --------------------------------------------------
      tags$div(
        style = "
          position: absolute;
          left: 10 px;
          display: flex;
          align-items: center;
          gap: 8px;
          margin-right: 20px;
        ",
        
        tags$img(
          src = "epic-logo.png", # File stored in www folder
          height = "35px"
        ),
      
        tags$img(
          src = "nicholas-school-logo.png", # File stored in www folder
          height = "35px"
        )
      ),
      
      # --------------------------------------------------
      # Header Title (Center)
      # --------------------------------------------------
      tags$span(
        "USACE-Wilmington District National Wetland Permits Explorer",
        style = "
        font-weight: bold;
        font-sze: 18px;
        color: Green;
        white-space: nowrap;
        margin-right: 25px;
        "
      )
    ),
    
    # --------------------------------------------------
    # Header Navigation Tabs (Center-right)
    # --------------------------------------------------
    tags$li(
      class = "dropdown",
      tags$a(
        href = "#shiny-tab-home",
        `data-toggle` = "tab",
        icon = icon("house"),
        "Home"
      )
    ),
    
    tags$li(
      class = "dropdown",
      tags$a(
        href = "#shiny-tab-page1",
        `data-toggle` = "tab",
        icon = icon("water"),
        "NWP Locations"
      )
    ),
    
    tags$li(
      class = "dropdown",
      tags$a(
        href = "#shiny-tab-page2",
        `data-toggle` = "tab",
        icon = icon("map"),
        "Cumulative Impacts"
      )
    ),
    
    tags$li(
      class = "dropdown",
      tags$a(
        href = "#shiny-tab-page3",
        `data-toggle` = "tab",
        icon = icon("table"),
        "All Permits"
      )
    ),
    
    # Help Button (Top Right)
    tags$li(
      class = "dropdown",
      actionLink(
        "help_btn",
        tagList(
          icon("circle-question"),
          "Help"
        ),
        style = "
        color: white;
        padding-top: 15px;
        padding-right: 20px;
        "
        )
      )
    ),
  # ==================================================
  # Format Dashboard Body
  # ==================================================
  dashboardBody(
    tabItems(
    # -------------------------------------
    # PAGE 0
    # -------------------------------------
    tabItem(
      tabName = "home",
      ...
    
    # -------------------------------------
    # PAGE 1
    # -------------------------------------
    ),
    tabItem(
      tabName = "page1",
      # -------------------------------------
      # PAGE 1 (Row 1): FILTER DATA PANEL
      # -------------------------------------
      fluidRow(column(
          width = 12,
          
          actionButton(
            "select_all",
            "Select All Filters",
            icon = icon("check-square")),
          
          actionButton(
            "clear_all",
            "Clear All Filters",
            icon = icon("square")),
          
          br(),
          br())),
      
      fluidRow(
        column(width = 2,
          checkboxGroupInput(
            "action_type_filter",
            "Action Type",
            choices = NULL)),
        column(width = 2,
          checkboxGroupInput(
            "mitigation_filter",
            "Compensatory Mitigation Required",
            choices = NULL)),
        column(width = 2,
          checkboxGroupInput(
            "authority_filter",
            "Permit Authority",
            choices = NULL)),
        column(width = 3,
          checkboxGroupInput(
            "impact_filter",
            "Impact Type",
            choices = NULL)),
        column(width = 3,
          checkboxGroupInput(
            "wetland_filter",
            "Wetland Type",
            choices = NULL))),
      
      # -------------------------------------
      # PAGE 1 (Row 2): COUNT VALUE BOXES
      # -------------------------------------       
      fluidRow(
        valueBoxOutput("box1", width = 3),
        valueBoxOutput("box2", width = 3),
        valueBoxOutput("box3", width = 3),
        valueBoxOutput("box4", width = 3)),
      
      # -------------------------------------
      # PAGE 1 (Row 3): NWPs MAP
      # ------------------------------------- 
      fluidRow(
        box(title = "NWPs Map",
            width = 12,
            collapsible = TRUE,
            leafletOutput("action_type_map",
                          height = 600))),
      # -------------------------------------
      # PAGE 1 (Row 4): NWP CHARTS
      # ------------------------------------- 
      fluidRow(
        box(title = "Action Types",
            width = 6,
            collapsible = TRUE,
            highchartOutput("action_type_pie",
                            height = 500)),
        box(title = "Wetland Types",
            width = 6,
            collapsible = TRUE,
            highchartOutput("wetland_bar",
                            height = 500))),
      
      # -------------------------------------
      # PAGE 1 (Row 5): NWP TABLE
      # ------------------------------------- 
      fluidRow(
        box(title = "Filtered Permit Records",
            width = 12,
            collapsible = TRUE,
            downloadButton("download_filtered",
                           "Download CSV"),
            br(),
            br(),
            DTOutput("permit_table")))
    
    # -------------------------------------
    # PAGE 2
    # -------------------------------------
    ),
    # Interactive permit location map by watershed level
    tabItem(
      tabName = "page2",
      # -------------------------------------
      # PAGE 2 (Row 1): CUMULATIVE IMPACTS BY WATERSHED MAP
      # -------------------------------------
      fluidRow(
        box(title = "HUC8 Watershed Impact Summary",
            width = 12,
            collapsible = TRUE,
            leafletOutput("huc8_pnn_map",
                          height = 600))),
      
      # -------------------------------------
      # PAGE 2 (Row 2): HUC8 COUNT VALUE BOXES
      # -------------------------------------       
      fluidRow(
        valueBoxOutput("box5", width = 3),
        valueBoxOutput("box6", width = 3),
        valueBoxOutput("box7", width = 3),
        valueBoxOutput("box8", width = 3)),
      
      # -------------------------------------
      # PAGE 2 (Row 3): HUC8 CHARTS
      # ------------------------------------- 
      fluidRow(
        box(title = "Action Types",
            width = 6,
            collapsible = TRUE,
            highchartOutput("action_type_pie2",
                            height = 450)),
        box(title = "Impact Type Distribution",
            width = 6,
            collapsible = TRUE,
            highchartOutput("impact_bar",
                            height = 450))),
      
      # -------------------------------------
      # PAGE 2 (Row 4): NWP TABLE
      # ------------------------------------- 
      fluidRow(
        box(title = "Filtered Permit Records by Selected Watershed",
            width = 12,
            collapsible = TRUE,
            downloadButton("download_filtered2",
                           "Download CSV"),
            br(),
            br(),
            DTOutput("permit_table2")))
    
    # -------------------------------------
    # PAGE 3
    # -------------------------------------
    ),
    tabItem(
      tabName = "page3",
      # -------------------------------------
      # PAGE 3 (Row 1): METRIC SELECTION
      # -------------------------------------
      
      fluidRow(
        
        box(
          title = "Impact & Mitigation Metric",
          width = 12,
          collapsible = TRUE,
          
          radioButtons(
            "impact_metric",
            NULL,
            
            choices = c(
              "Authorized Fill Acres" = "auth_fill_acres",
              "Authorized Structure Acres" = "auth_struc_acres",
              "Authorized Dredge Fill Acres" = "auth_drg_fill_acres",
              "Authorized Dredge Removal Acres" = "auth_drg_remvl_acres",
              "Mitigation Required Acres" = "mit_req_acres"
            ),
            
            selected = "auth_fill_acres",
            inline = TRUE))
        ),
      
      # -------------------------------------
      # PAGE 3 (Row 2): VALUE BOXES
      # -------------------------------------
      
      fluidRow(
        
        valueBoxOutput("impact_box9", width = 3),
        valueBoxOutput("impact_box10", width = 3),
        valueBoxOutput("impact_box11", width = 3),
        valueBoxOutput("impact_box12", width = 3)

      ),
      
      # -------------------------------------
      # PAGE 3 (Row 3): MAP
      # -------------------------------------
      
      fluidRow(
        
        box(
          title = "Impact Map",
          width = 12,
          collapsible = TRUE,
          
          leafletOutput(
            "impact_map",
            height = 650)
        )),
      
      # -------------------------------------
      # PAGE 3 (Row 4): CHARTS
      # -------------------------------------
      
      fluidRow(
        
        box(
          title = "Top Permit Authorities",
          width = 6,
          collapsible = TRUE,
          
          highchartOutput(
            "impact_authority_chart",
            height = 450
          )),
        
        box(
          title = "Impact Type Distribution",
          width = 6,
          collapsible = TRUE,
          
          highchartOutput(
            "impact_type_chart",
            height = 450)
        )),
      
      # -------------------------------------
      # PAGE 3 (Row 5): TABLE
      # -------------------------------------
      
      fluidRow(
        
        box(
          title = "Permit Records",
          width = 12,
          collapsible = TRUE,
          
          downloadButton(
            "impact_download",
            "Download CSV"),
          
          br(),
          br(),
          
          DTOutput("impact_table")
    )))
    ),
  
####################
#### INFO-MODAL ####
####################

InfoModal <- modalDialog(
  title = HTML(
    "<b>USACE-Wilmington Distrist National Wetland Permit Explorar</b>"
  ),
  
  # --------------------------------------------------
  # QUICK START
  # --------------------------------------------------
  
  HTML("<b>Quick Start</b>"),
  HTML("<br><br>"),
  icon(
    name = "filter",
    lib = "font-awesome",
    style = "font-size: 17px"
  ),
  HTML(
    " Use the filters at the top of the page to select permit characteristics, years, impact types, and wetland types."
  ),
  HTML("<br>"),
  
  icon(
    name = "map-location-dot",
    lib = "font-awesome",
    style = "font-size: 17px"
  ),
  HTML(
    " Zoom and pan throughout the map to explore permit locations."
  ),
  HTML("<br>"),
  
  icon(
    name = "computer-mouse",
    lib = "font-awesome",
    style = "font-size: 17px"
  ),
  HTML(
    " Click a permit location to view permit details and associated impacts."
  ),
  HTML("<br>"),
  
  icon(
    name = "chart-column",
    lib = "font-awesome",
    style = "font-size: 17px"
  ),
  HTML(
    " Use the Cumulative Impacts tab to explore impact trends across permit types, years, watersheds, and wetland categories."
  ),
  HTML("<br>"),
  
  icon(
    name = "table",
    lib = "font-awesome",
    style = "font-size: 17px"
  ),
  HTML(
    " Use the All Permits page to search, filter, and download permit records."
  ),
  
  HTML("<br><br>"),
  
  # --------------------------------------------------
  # ABOUT
  # --------------------------------------------------
  
  HTML("<b>About This Dashboard</b>"),
  HTML("<br><br>"),
  
  HTML(
    "This dashboard provides public access to Clean Water Act Section 404 permit records and associated aquatic resource impacts within the U.S. Army Corps of Engineers Wilmington District. The application was developed to improve transparency and support exploration of cumulative impacts associated with Nationwide Permits."
  ),
  HTML("<br><br>"),
  
  HTML(
    "Users can visualize permit locations, summarize impact trends, explore wetland and stream impacts, and evaluate cumulative impacts across geographic areas and permit categories."
  ),
  HTML("<br><br>"),
  
  HTML(
    "Results should be interpreted as a screening and exploratory tool. Local conditions, permit files, mitigation requirements, and professional review should be considered when evaluating individual permits or cumulative impacts."
  ),
  HTML("<br><br>"),
  
  # --------------------------------------------------
  # DATA SOURCES
  # --------------------------------------------------
  
  HTML("<b>Data Sources</b>"),
  HTML("<br><br>"),
  
  tags$ul(
    tags$li(
      "USACE ORM2 permit records"
    ),
    tags$li(
      "National Wetlands Inventory (NWI)"
    ),
    tags$li(
      "Hydrologic Unit Boundary datasets"
    ),
    tags$li(
      "Associated mitigation and impact reporting data"
    )
  ),
  
  HTML("<br>"),
  
  # --------------------------------------------------
  # CONTACT
  # --------------------------------------------------
  
  HTML("<b>More Information</b>"),
  HTML("<br><br>"),
  
  tags$ul(
    tags$li(
      "Project developed through the Environmental Policy Innovation Center (EPIC) and Duke University."),
    tags$li(
      "Source code and methodology available on GitHub."),
    tags$li(
      "For questions or feedback, contact the project team.")),
  
  HTML("<br><br>"),
  HTML(
    "<i>Last updated: December 2026</i>"),
  easyClose = TRUE,
  size = "l",
  footer = modalButton("Close")
)),

################
#### SERVER ####
################
server = function(session, input, output){
  
  # --------------------------------------------------
  # PAGE 1 (Row 1): CREATE FILTER DATA
  # --------------------------------------------------
  observeEvent(input$select_all, {

    updateCheckboxGroupInput(
      session,
      "action_type_filter",
      selected = sort(unique(NC_waters$action_type)))
    
    updateCheckboxGroupInput(
      session,
      "mitigation_filter",
      selected = sort(unique(NC_waters$compensatory_mitigation_rqd)))
    
    updateCheckboxGroupInput(
      session,
      "authority_filter",
      selected = sort(unique(NC_waters$permit_authority)))
    
    impact_choices <- NC_waters %>%
      distinct(impact_type) %>%
      mutate(display = case_when(
        impact_type == "Conversion of waters type (forested wetland to emergent wetland, stream to lake)" ~ "Conversion of waters type", 
        impact_type == "Dredging (Section 10)" ~ "Dredging",
        impact_type == "Excavation associated with the discharge of dredged or fill material" ~ "Excavation",
        impact_type == "Other (Aquaculture, Work, Aerial or Submarine cable crossings)" ~ "Other",
        impact_type == "Removal (Sec 10 structures)" ~ "Structure (to remove)",
        impact_type == "Structure (Sec 10 only)" ~ "Structure (to build)",
        impact_type == "Transport of dredged material (Sec 103)" ~ "Dredged material transport",
        impact_type == "Work (non-fill, Section 10)" ~ "Other",
        impact_type == "" ~ "Unknown",
        
        TRUE ~ impact_type #Leaves categories we're not renaming the same (eg. Ecological restoration) 
      ))
    
    updateCheckboxGroupInput(
      session,
      "impact_filter",
      selected = impact_choices$impact_type)
    
    updateCheckboxGroupInput(
      session,
      "wetland_filter",
      selected = sort(unique(NC_waters$resource_type)))
  })
  
  # --------------------------------------------------
  # PAGE 1 (Row 1): APPLY FILTER DATA
  # --------------------------------------------------
  filtered_data <- reactive({
    dat <- NC_waters
    
    if (!is.null(input$fiscal_year_filter) &&
        length(input$fiscal_year_filter) > 0) {
      dat <- dat %>%
        filter(fiscal_year %in% input$fiscal_year_filter)}
    
    if (!is.null(input$action_type_filter) &&
        length(input$action_type_filter) > 0) {
      dat <- dat %>%
        filter(action_type %in% input$action_type_filter)}
    
    if (!is.null(input$mitigation_filter) &&
        length(input$mitigation_filter) > 0) {
      dat <- dat %>%
        filter(compensatory_mitigation_rqd %in% input$mitigation_filter)}
    
    if (!is.null(input$authority_filter) &&
        length(input$authority_filter) > 0) {
      dat <- dat %>%
        filter(permit_authority %in% input$authority_filter)}
    
    if (!is.null(input$impact_filter) &&
        length(input$impact_filter) > 0) {
      dat <- dat %>%
        filter(impact_type %in% input$impact_filter)}
    
    if (!is.null(input$wetland_filter) &&
        length(input$wetland_filter) > 0) {
      dat <- dat %>%
        filter(resource_type %in% input$wetland_filter)}
    
  })
  
  # --------------------------------------------------
  # PAGE 1 (Row 2): COUNT VALUE BOXES
  # --------------------------------------------------
  output$box1 <- renderValueBox({
    valueBox(
      value = n_distinct(filtered_data()$da_number),
      subtitle = "Permits",
      icon = icon("file-alt"),
      color = "aqua")
  })
  
  output$box2 <- renderValueBox({
    valueBox(
      value = n_distinct(filtered_data()$action_type),
      subtitle = "Action Types",
      icon = icon("tasks"),
      color = "orange")
  })
  
  output$box3 <- renderValueBox({
    valueBox(
      value = n_distinct(filtered_data()$resource_type),
      subtitle = "Wetland Types",
      icon = icon("leaf"),
      color = "green")
  })
  
  output$box4 <- renderValueBox({
    valueBox(
      value = n_distinct(filtered_data()$impact_type),
      subtitle = "Impact Types",
      icon = icon("water"),
      color = "red")
  })
  
  
  # --------------------------------------------------
  # PAGE 1 (Row 3): NWPs MAP
  # --------------------------------------------------
  output$action_type_map <- renderLeaflet({
    dat <- filtered_data()
    leaflet(dat) %>%
      addProviderTiles(providers$Esri.WorldGrayCanvas) %>%
      addPolygons(data = NC_HUC8,
                  fillColor = "grey",
                  fillOpacity = 0.1,
                  color = "black",
                  weight = 1) %>%
      addCircleMarkers(
        radius = 3,
        stroke = FALSE,
        fillOpacity = 0.7,
        color = ~pal_action(action_type),
        fillColor = ~pal_action(action_type),
        
        popup = ~paste0(
          "<b>DA Number:</b> ", da_number,
          "<br><b>Action Type:</b> ", action_type,
          "<br><b>Fiscal Year:</b> ", fiscal_year,
          "<br><b>Wetland Type:</b> ", resource_type)) %>%
      
      addLegend(
        position = "topright",
        pal = pal_action,
        values = dat$action_type,
        title = "Action Type") %>%
      
      fitBounds(
        lng1 = -84.4,
        lat1 = 33.8,
        lng2 = -75.4,
        lat2 = 36.6)
  })
  
  # --------------------------------------------------
  # PAGE 1 (Row 4): NWP CHARTS
  # --------------------------------------------------
  # Action Type Pie Chart
  output$action_type_pie <- renderHighchart({
    pie_data <- filtered_data()  %>%
      count(action_type)
    hchart(pie_data,"pie",
           hcaes(name = action_type, y = n)) %>%
      hc_exporting(enabled = TRUE) %>%
      hc_add_theme(hc_theme_smpl()) %>%
      hc_plotOptions(
        pie = list(
          colorByPoint = TRUE,
          showInLegend = TRUE,
          innerSize = "60%",
          size = 250,
          dataLabels = list(
            enabled = TRUE,
            format = "{point.name}: {point.percentage:.1f}%")))
  })
  # Wetland Type Bar Chart
  output$wetland_bar <- renderHighchart({
    bar_data <- filtered_data() %>%
      count(resource_type)
    hchart(bar_data,"column",
           hcaes(x = resource_type,y = n)) %>%
      hc_yAxis(
        title = list(text = "Count")) %>%
      hc_xAxis(
        title = list(text = "")) %>%
      hc_exporting(enabled = TRUE)
  })
  
  # -------------------------------------
  # PAGE 1 (Row 5): NWP TABLE
  # ------------------------------------- 
  output$permit_table <- renderDT({
    filtered_data() %>%
      st_drop_geometry()},
    options = list(
      pageLength = 10,
      scrollX = TRUE
    ))
  
  output$download_filtered <- downloadHandler(
    filename = function() {
      paste0(
        "NWP_Filtered_",
        Sys.Date(),
        ".csv")},
    content = function(file) {
      write.csv(
        filtered_data() %>%
          st_drop_geometry(),
        file,
        row.names = FALSE)
      })
  
  
  # --------------------------------------------------
  # PAGE 2 (Row 1): CUMULATIVE IMPACTS BY WATERSHED MAP
  # --------------------------------------------------
  output$huc8_pnn_map <- renderLeaflet({
    
    leaflet(NC_HUC8_map) %>%
      
      addProviderTiles(
        providers$Esri.WorldGrayCanvas) %>%
      
      addPolygons(
        layerId = ~HUC_8,
        fillColor = ~pal_pnn2(pnn_count),
        fillOpacity = 0.8,
        color = "black",
        weight = 1,
        popup = ~paste(
          "<b>HUC8:</b>", HUC_8,
          "<br><b>Number of PNNs:</b>", pnn_count),
        highlightOptions = highlightOptions(
          weight = 3,
          color = "yellow",
          bringToFront = TRUE)) %>%
      
      addLegend(
        position = "topright",
        pal = pal_pnn2,
        values = ~pnn_count,
        title = "Unique PNN Impact Count")
  })
  
  # Reactive HUC8 Selection
  selected_huc8 <- reactiveVal(
    NC_HUC8_map$HUC_8[
      which.max(NC_HUC8_map$pnn_count)])
  
  observeEvent(input$huc8_pnn_map_shape_click, {
    click <- input$huc8_pnn_map_shape_click
    req(click$id)
    selected_huc8(click$id)
  })
  
  selected_huc8_data <- reactive({
    req(selected_huc8())
    permits_huc8 %>%
      filter(
        as.character(HUC_8) ==
          as.character(selected_huc8()))
  })
  
  # Impact Type Summary
  impact_summary <- reactive({
    selected_huc8_data() %>%
      st_drop_geometry() %>%
      filter(!is.na(impact_type)) %>%
      group_by(impact_type) %>%
      summarise(
        PNNs = n_distinct(pnn),
        .groups = "drop") %>%
      arrange(desc(PNNs))
  })
  
  # Action Type Summary
  action_summary <- reactive({
    selected_huc8_data() %>%
      st_drop_geometry() %>%
      filter(!is.na(action_type)) %>%
      group_by(action_type) %>%
      summarise(
        PNNs = n_distinct(pnn),
        .groups = "drop") %>%
      arrange(desc(PNNs))
  })
  
  
  # --------------------------------------------------
  # PAGE 2 (Row 2): HUC8 COUNT VALUE BOXES
  # --------------------------------------------------
  output$box5 <- renderValueBox({
    valueBox(
      value = n_distinct(selected_huc8_data()$da_number),
      subtitle = "Permits",
      icon = icon("file-alt"),
      color = "aqua")
  })
  
  output$box6 <- renderValueBox({
    valueBox(
      value = n_distinct(selected_huc8_data()$action_type),
      subtitle = "Action Types",
      icon = icon("tasks"),
      color = "orange")
  })
  
  output$box7 <- renderValueBox({
    valueBox(
      value = n_distinct(selected_huc8_data()$resource_type),
      subtitle = "Wetland Types",
      icon = icon("leaf"),
      color = "green")
  })
  
  output$box8 <- renderValueBox({
    valueBox(
      value = n_distinct(selected_huc8_data()$impact_type),
      subtitle = "Impact Types",
      icon = icon("water"),
      color = "red")
  })
  
  
  # --------------------------------------------------
  # PAGE 2 (Row 3): HUC8 CHARTS
  # --------------------------------------------------
  # Action Type Pie Chart
  output$action_type_pie2 <- renderHighchart({
    pie_data2 <- selected_huc8_data()  %>%
      count(action_type)
    hchart(pie_data2,"pie",
           hcaes(name = action_type, y = n)) %>%
      hc_exporting(enabled = TRUE) %>%
      hc_add_theme(hc_theme_smpl()) %>%
      hc_plotOptions(
        pie = list(
          colorByPoint = TRUE,
          showInLegend = TRUE,
          innerSize = "60%",
          size = 250,
          dataLabels = list(
            enabled = TRUE,
            format = "{point.name}: {point.percentage:.1f}%")))
  })
  # Wetland Type Bar Chart
  output$impact_bar <- renderHighchart({
    bar_data2 <- selected_huc8_data() %>%
      count(resource_type)
    hchart(bar_data2,"column",
           hcaes(x = resource_type,y = n)) %>%
      hc_yAxis(
        title = list(text = "Count")) %>%
      hc_xAxis(
        title = list(text = "")) %>%
      hc_exporting(enabled = TRUE)
  })
  
  # -------------------------------------
  # PAGE 2 (Row 4): HUC8 TABLE
  # ------------------------------------- 
  output$permit_table2 <- renderDT({
    selected_huc8_data() %>%
      st_drop_geometry()},
    options = list(
      pageLength = 25,
      scrollX = TRUE
    ))
  
  output$download_filtered2 <- downloadHandler(
    filename = function() {
      paste0(
        "NWP_Filtered_",
        Sys.Date(),
        ".csv")},
    
    content = function(file) {
      write.csv(
        selected_huc8_data() %>%
          st_drop_geometry(),
        file,
        row.names = FALSE)})
  
  # --------------------------------------------------
  # PAGE 3: Value Boxes
  # --------------------------------------------------
  # Map metric labels
  metric_title <- reactive({
    switch(
      input$impact_metric,
      "auth_fill_acres" =
        "Authorized Fill Acres",
      "auth_struc_acres" =
        "Authorized Structure Acres",
      "auth_drg_fill_acres" =
        "Authorized Dredge Fill Acres",
      "auth_drg_remvl_acres" =
        "Authorized Dredge Removal Acres",
      "mit_req_acres" =
        "Mitigation Required Acres")
  })
  
  #Reactive Dataset
  impact_data <- reactive({
    req(input$impact_metric)
    NC_waters %>%
      filter(
        !is.na(.data[[input$impact_metric]]),
        .data[[input$impact_metric]] > 0)
  })
  
  # Value Boxes
  output$box9 <- renderValueBox({
    valueBox(round(
          sum(impact_data()[[input$impact_metric]],
            na.rm = TRUE),
        2),
      "Total Acres",
      icon = icon("water"),
      color = "aqua")
  })
  
  output$box10 <- renderValueBox({
    valueBox(
      n_distinct(
        impact_data()$da_number),
      "Permits",
      icon = icon("file"),
      color = "orange")
  })
  
  output$box11 <- renderValueBox({
    valueBox(
      n_distinct(
        impact_data()$NC_HUC8),
      "HUC8 Watersheds",
      icon = icon("map"),
      color = "green")
  })
  
  output$box12 <- renderValueBox({
    valueBox(
      round(
        mean(
          impact_data()[[input$impact_metric]],
          na.rm = TRUE
        ),
        2
      ),
      "Average Acres",
      icon = icon("chart-bar"),
      color = "red")
  })
  # --------------------------------------------------
  # PAGE 3: Impact Map
  # --------------------------------------------------
  pal_acres <- reactive({
    colorNumeric(
      palette = "viridis",
      domain = impact_data()[[input$impact_metric]],
      na.color = "transparent")
  })
  
  output$impact_map <- renderLeaflet({
    dat <- impact_data()
    dat$metric_value <- dat[[input$impact_metric]]
    leaflet() %>%
      
      addProviderTiles(
        providers$Esri.WorldGrayCanvas) %>%
      
      addPolygons(
        data = NC_HUC8,
        fillColor = "grey",
        fillOpacity = 0.1,
        color = "black",
        weight = 1) %>%
      
      addCircleMarkers(
        data = dat,
        radius = ~pmax(2, sqrt(metric_value)),
        fillColor = ~pal_acres()(metric_value),
        color = ~pal_acres()(metric_value),
        fillOpacity = 0.5,
        weight = 1,

        popup = ~paste0(
          "<b>DA Number:</b> ", da_number,
          "<br><b>",
          metric_title(),
          ":</b> ",
          round(metric_value, 2))) %>%
      
      addLegend(
        position = "topright",
        pal = pal_acres(),
        values = dat$metric_value,
        title = metric_title()) %>%
      
      fitBounds(
        lng1 = -84.4,
        lat1 = 33.8,
        lng2 = -75.4,
        lat2 = 36.6)
  })
  
  # --------------------------------------------------
  # PAGE 3: Permit Authority Chart
  # --------------------------------------------------
  output$impact_authority_chart <- renderHighchart({
    dat <- impact_data() %>%
      st_drop_geometry() %>%
      group_by(permit_authority) %>%
      
      summarise(
        Acres = sum(
          .data[[input$impact_metric]],
          na.rm = TRUE),
        .groups = "drop") %>%
      
      arrange(desc(Acres))
    
    hchart(dat,
      "column",
      hcaes(
        x = permit_authority,
        y = Acres))
  })
  
  # --------------------------------------------------
  # PAGE 3: Impact Type Chart
  # --------------------------------------------------
  output$impact_type_chart <- renderHighchart({
    dat <- impact_data() %>%
      st_drop_geometry() %>%
      group_by(impact_type) %>%
      
      summarise(
        Acres = sum(
          .data[[input$impact_metric]],
          na.rm = TRUE),
        .groups = "drop")
    
    hchart(
      dat,
      "bar",
      hcaes(
        x = impact_type,
        y = Acres))
  })
  
  # --------------------------------------------------
  # PAGE 3: Table
  # --------------------------------------------------
  output$impact_table <- renderDT({
    
    impact_data() %>%
      st_drop_geometry() %>%

      select(
        da_number,
        permit_authority,
        impact_type,
        all_of(input$impact_metric)
        )},
  options = list(
    pageLength = 10,
    scrollX = TRUE
  ))
  
  output$impact_download <- downloadHandler(
    filename = function() {
      paste0(
        input$impact_metric,
        "_",
        Sys.Date(),
        ".csv"
        )},
    content = function(file) {
      write.csv(
        impact_data() %>%
          st_drop_geometry(),
        file,
        row.names = FALSE)
  })
  
  # --------------------------------------------------
  # Help button
  # --------------------------------------------------
  
  observeEvent(input$help_btn, {
    showModal(InfoModal)
  })
} # End Server function

# Run the application 
shinyApp(ui = ui, server = server))
#=========================================================
# SET 10 : Product Category Analysis
#=========================================================

# Install packages (Run only once)
# install.packages(c("shiny","shinydashboard","plotly","DT"))

library(shiny)
library(shinydashboard)
library(plotly)
library(DT)

#=========================================================
# Dataset
#=========================================================

product_data <- data.frame(
  Category = c("Electronics","Clothing","Appliances"),
  Sales = c(50000,35000,40000)
)

# Save CSV for Tableau
write.csv(product_data,
          "Product_Categories.csv",
          row.names = FALSE)

#=========================================================
# UI
#=========================================================

ui <- dashboardPage(
  
  dashboardHeader(title="Product Category Dashboard"),
  
  dashboardSidebar(
    sidebarMenu(
      menuItem("Dashboard", tabName="dashboard",
               icon=icon("dashboard"))
    )
  ),
  
  dashboardBody(
    
    fluidRow(
      
      box(
        title="Funnel Chart",
        width=6,
        status="primary",
        solidHeader=TRUE,
        plotlyOutput("funnelPlot",height=350)
      ),
      
      box(
        title="Pie Chart",
        width=6,
        status="primary",
        solidHeader=TRUE,
        plotlyOutput("piePlot",height=350)
      )
      
    ),
    
    fluidRow(
      
      box(
        title="Sales Table",
        width=12,
        status="primary",
        solidHeader=TRUE,
        DTOutput("salesTable")
      )
      
    ),
    
    fluidRow(
      
      box(
        title="Insights",
        width=12,
        status="success",
        solidHeader=TRUE,
        
        HTML("
<h4>Product Category Analysis</h4>

<ul>
<li>Electronics has the highest sales.</li>
<li>Appliances ranks second.</li>
<li>Clothing has the lowest sales.</li>
<li>The dashboard combines all visualizations for interactive exploration.</li>
</ul>

")
        
      )
      
    )
    
  )
  
)

#=========================================================
# Server
#=========================================================

server <- function(input, output){
  
  # Funnel Chart
  output$funnelPlot <- renderPlotly({
    
    plot_ly(
      type="funnel",
      y=product_data$Category,
      x=product_data$Sales
    ) %>%
      layout(title="Sales Conversion Funnel")
    
  })
  
  # Pie Chart
  output$piePlot <- renderPlotly({
    
    plot_ly(
      product_data,
      labels=~Category,
      values=~Sales,
      type="pie"
    ) %>%
      layout(title="Sales Distribution by Category")
    
  })
  
  # Table
  output$salesTable <- renderDT({
    
    datatable(
      product_data,
      options=list(pageLength=5)
    )
    
  })
  
}

#=========================================================
# Run App
#=========================================================

options(shiny.launch.browser=TRUE)

shinyApp(ui,server)

#=========================================================
# Console Insight
#=========================================================

cat("\n")
cat("Insights\n")
cat("1. Electronics has the highest sales.\n")
cat("2. Appliances rank second.\n")
cat("3. Clothing has the lowest sales.\n")
cat("4. Dashboard combines funnel chart, pie chart and table.\n")
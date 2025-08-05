dashboardPage(
  dashboardHeader(title = "Log Analyzer"),
  dashboardSidebar(
            sliderInput("bins",
                        "Number of bins:",
                        min = 1,
                        max = 50,
                        value = 30)
           ,fileInput("fileUpload", "Log files",  multiple = TRUE
                      ,accept = c(".txt", ".out", ".log")
                      ,buttonLabel = "Browse..."
                      ,placeholder = "No file selected"
                      ,capture = NULL)
           ,selectInput("lstFiles", "Loaded", "", selectize=FALSE, multiple = TRUE, size = 10) 
           ,textInput("txtRecords", "Records",  value = "")
           ,textInput("txtView",    "Selected", value = "")
           ,checkboxInput("chkHead", "Show head", TRUE) 
     
  ),
  dashboardBody(
     useShinyjs(),
     includeCSS("www/mtparser.css"),
     box(title = "Filtros", status = "primary", solidHeader = TRUE, width = 12,
         id = "boxFilter",  collapsible = TRUE, closable = FALSE
        ,fluidRow(column(1, selectInput("cboApp", "Aplicacion", choices=c("All" = "all"), selected = NULL, multiple = TRUE,
                      selectize = TRUE, width = NULL, size = NULL))
                  ,column(1,selectInput("cboMsg", "Mensaje", choices=c("All" = "all"), selected = NULL, multiple = FALSE,
                      selectize = TRUE, width = NULL, size = NULL))
        )  
        
    )     
    ,box(title = "Graphs", status = "primary", solidHeader = TRUE, width = 12,
         id = "boxGraphs",  collapsible = TRUE, closable = FALSE
        ,fluidRow( column(6, plotOutput("distPlot"))
                  ,column(6, plotlyOutput("plotRight"))
        )  
    )     
    ,box(title = "Data", status = "primary", solidHeader = TRUE, width = 12,
         id = "boxData",  collapsible = TRUE, closable = FALSE
        ,DT::dataTableOutput("tblData")
    )     
     
  )
)

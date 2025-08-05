server = function(input, output, session) {
    refreshData = function() {
       renderTable()
       render3d()
    }
    renderTable = function() {
        defs = list(
          list(visible = FALSE, targets = ncol(CA$dfActive) - 1)
        )
       
      options = list(
         pageLength = 5,
         scrollX = TRUE,
         columnDefs = defs
      )

       options = list(pageLength = 50, scrollx = TRUE)
         output$tblData <- DT::renderDataTable(CA$dfActive,
                                        options = options,
                                        rownames = FALSE)       
    }
    render3d = function() {
      output$plotRight = renderPlotly({
      plot_ly(x=CA$dfPlot$Read, y = CA$dfPlot$Threads, z=CA$dfPlot$Elapsed, 
             type = 'mesh3d'
            ,mode = 'markers+lines'
            ,marker = list(size = 6,
                           color = ~CA$dfPlot$Elapsed,          # Color en función del tiempo
                           colorscale = 'Viridis',   # Escala de color
                           showscale = TRUE          # Muestra la leyenda de colores
                      )         
         ) %>%
  layout(
    scene = list(
      xaxis = list(title = "leido"),
      yaxis = list(title = "threads"),
      zaxis = list(title = "tiempo")
    )
  )
    })       
    }
    loadCombos = function() {
       CA$loaded = TRUE
       updateSelectInput(session,"cboApp", choices=CA$getComboApp(),selected=c("all"))
       
       updateSelectInput(session,"cboMsg", choices=CA$getComboMsg(),selected=c("all"))
    }
    output$distPlot = renderPlot({
        # generate bins based on input$bins from ui.R
        x    <- faithful[, 2]
        bins <- seq(min(x), max(x), length.out = input$bins + 1)

        # draw the histogram with the specified number of bins
        hist(x, breaks = bins, col = 'darkgray', border = 'white',
             xlab = 'Waiting time to next eruption (in mins)',
             main = 'Histogram of waiting times')
    })
    observeEvent(input$fileUpload, {
       CA$dfLoaded =  lapply(input$fileUpload$datapath, function(x) {
                             read.csv(x, header = FALSE, sep=":")
                      })
       names(CA$dfLoaded) = input$fileUpload$name
       updateSelectInput(session, "lstFiles", choices=input$fileUpload$name, selected=input$fileUpload$name)
       for(i in 1:length(CA$dfLoaded)) CA$dfLoaded[[i]] = head(CA$dfLoaded[[i]], -1)
    })
    observeEvent(input$lstFiles, {
       CA$dfNames = input$lstFiles
       init = CA$makeDF();
       rows = ifelse(is.null(CA$dfActive), 0, nrow(CA$dfActive))
       updateTextInput(session, "txtRecords",value = rows)
       if (init) loadCombos()
       refreshData()
    })
    observeEvent(input$cboMsg, ignoreInit = TRUE, {
       if (is.null(CA$dfActive)) return()
       CA$filterMsg(input$cboMsg)
       refreshData()
    })
}

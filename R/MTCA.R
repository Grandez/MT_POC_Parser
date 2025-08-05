# Objeto global para guardar la configuracion
# Y los objetos
# Almacenamos tambien las monedas y sus nombres
MTCA = R6::R6Class("MTCA"
  ,portable   = FALSE
  ,cloneable  = FALSE
  ,lock_class = TRUE
  ,public = list(
      msg      = NULL
     ,dfLoaded = NULL
     ,dfNames  = NULL
     ,dfActive = NULL
     ,dfPlot   = NULL
     ,loaded   = TRUE
     ,print    = function() { message("Singleton for APP WEB")}
     ,initialize = function() {
        loadApps()
     }
     ,makeDF  = function() {
        header = c("App", "Tms", "PID","Thread","Package", "Method", "Line", "Message")
        self$dfActive = do.call("rbind", dfLoaded[dfNames])
        colnames(self$dfActive) = c(header, paste0("Data", seq(1:(ncol(dfActive) - length(header)))))
        self$dfActive$epoch = self$dfActive$Tms
        self$dfActive$Tms = as.POSIXct(dfActive$Tms / 1000)
        self$dfActive = self$dfActive[order(-dfActive$epoch),]
        self$loaded
     }
     ,getComboApp = function() {
        df = left_join(data.frame("Name"=unique(dfActive$App)), apps)
        lbl = paste(df$Name, df$Desc, sep = " -")
        names(lbl) = df$Name
        c("Todo"="all", lbl)
     }
     ,getComboMsg = function() {
        df = left_join(data.frame("Code"=unique(dfActive$Message)), msgs)
        lbl = paste(df$Code, df$Desc, sep = " - ")
        names(lbl) = df$Code
        c("all", df$Code)
     }
     ,filterMsg = function(msg) {
        self$dfActive = dfActive %>% filter(Message == msg)
        cols = strsplit(msgs[msgs$Code == msg,"Cols"],";")[[1]]
        self$dfActive = dfActive %>% separate(Data1, into = cols, sep = ";")
        for (col in cols) self$dfActive[,col] = as.integer(self$dfActive[,col])
        preparePlots(msg)
     }
  )
  ,private = list(
       cache    = list() # Cache mensajes
      ,apps     = NULL
      ,msgs     = NULL
      ,rest     = NULL
      ,ctcNames = NULL
      ,loadApps = function() {
         private$apps = read.csv("resources/app.csv", header = TRUE, sep=":")
         private$msgs = read.csv("resources/msg.csv", header = TRUE, sep=":")
      }
     ,preparePlots = function(msg) {
        switch(msg
           ,"SMR01001" = plot3d()
           
        )
     }
     ,plot3d = function() {
        df = dfActive[,c("Read", "Threads", "Elapsed")]
        row.names(df) = NULL
        self$dfPlot = df %>% group_by(Read, Threads) %>% summarise(Elapsed = mean(Elapsed), .groups="drop")
     }
     # ,logsess = as.integer(Sys.time())
     # ,logs    = c(rep(0,10))
     # ,logn    = c(rep("", 10))
     # ,logi    = 1
    #  ,.getNameByID = function (id, type) {
    #      info = hID$get(id)
    #      if (is.null(info)) info = .addSymbol(id)
    #      .getName(info, type)
    #  }
    #  ,.getNameBySym = function (sym, type) {
    #      info = hSym$get(sym)
    #      if (is.null(info)) info = .addSymbol(sym)
    #      .getName(info, type)
    #  }
    # ,.addSymbol = function(code) {
    #      if (is.numeric(code)) tblCurrencies$select(id=code)
    #      else                  tblCurrencies$select(symbol=code)
    #
    #      info = list()
    #      if (is.null(tblCurrencies$current)) {
    #        info$id     = code
    #        info$symbol = code
    #        info$name   = code
    #        info$lbl    = code
    #        info$lbl32  = code
    #        info$lbl20  = code
    #      }
    #      else {
    #         info$id     = tblCurrencies$current$id
    #         info$symbol = tblCurrencies$current$symbol
    #         info$name   = tblCurrencies$current$name
    #         info$lbl    = paste0(info$symbol, " - ", info$name)
    #         info$lbl32  = ifelse(nchar(info$lbl) > 32, substr(info$lbl, 1, 20), info$lbl)
    #         info$lbl20  = ifelse(nchar(info$lbl) > 30, substr(info$lbl, 1, 32), info$lbl)
    #      }
    #      hID$put (info$id,     info)
    #      hSym$put(info$symbol, info)
    #      info
    # }
    # ,.getName = function(info, type) {
    #     if (type == "id")     return (info$id)
    #     if (type == "symbol") return (info$symbol)
    #     if (type == "name")   return (info$name)
    #     if (type == "full")   return (info$lbl)
    #     if (type == "long")   return (info$lbl32)
    #     if (type == "medium") return (info$lbl20)
    # }
    # ,loadFiats = function() {
    #      info = list()
    #      info$id     = 99999
    #      info$symbol = "EUR"
    #      info$name   = "Euro"
    #      info$lbl    = paste0(info$symbol, " - ", info$name)
    #      info$lbl32  = info$lbl
    #      info$lbl20  = info$lbl
    #      hSym$put(info$symbol, info)
    #      hID$put (info$id, info)
    #      info$id     = 99998
    #      info$symbol = "USD"
    #      info$name   = "US Dollar"
    #      info$lbl    = paste0(info$symbol, " - ", info$name)
    #      info$lbl32  = info$lbl
    #      info$lbl20  = info$lbl
    #      hSym$put(info$symbol, info)
    #      hID$put (info$id, info)
    # }
     ,finalize = function() {
         # private$tblCurrencies = NULL
         # private$tblCameras    = NULL
         # private$hID    = NULL
         # private$hSym   = NULL
         # private$hCam   = NULL
      #   self$factory$clear()
     }

  )
)

# yataSetCookie = function(key, value) {
#     browser()
#   string = sprintf("Cookies.set(\'%s\', \'%s\');", key, value)
#   runjs(string)
# }

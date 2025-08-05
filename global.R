library(tidyverse)
library(shiny)
library(shinyjs)
library(shinydashboard)
library(DT)
library(plotly)

files = list.files(path="R", pattern="\\.R$", recursive=TRUE, full.names=T, ignore.case=F)
sapply(files,source)

if (exists("CA")) rm("CA")
assign("CA", MTCA$new(), envir=.GlobalEnv)

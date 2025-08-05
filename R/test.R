library(tidyverse)
library(plotly)

loadFile = function() {
   read.csv("c:\\tmp\\mt\\matrix.log", header = FALSE, sep=":")
}

df = loadFile()
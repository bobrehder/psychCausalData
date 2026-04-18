library (plyr)
library (openxlsx)
library (purrr)
library (devtools)
library (openxlsx)

source ("../dataset.types.R")
source ("../dataset.info.R")

generic.data.info.defs = c (
  'cc3.cat.data.info','cc3.cat.full.data.info','cc4.cat.data.info','cc4.cat.full.data.info','cc5.cat.full.data.info',
  'ch3.cat.data.info','ch4.cat.data.info','ch5.cat.data.info',
  'ce3.cat.data.info','ce3.cat.full.data.info','ce4.cat.data.info','ce4.cat.full.data.info','ce5.cat.full.data.info',
  'cc3.cp.data.info','ch3.cp.data.info','ce3.cp.data.info'
)
l_ply (generic.data.info.defs, \(di1) {
  eval (parse (text=paste ('use_data (', di1, ', overwrite=T)')))
})

dir = '../Clean Data'
dataset.info = imap (dataset.info, \(d.info, d.name) {
  dataset = read.xlsx (file.path (dir, paste (d.name, 'xlsx', sep='.')))
  d.info$betw.factors = strsplit (dataset$betw.factors[1], ', ')[[1]]
  dataset$betw.factors = NULL
  assign  (d.name, dataset)
  eval (parse (text=paste ('use_data (', d.name, ', overwrite=T)')))
  d.info
})

use_data (dataset.info, overwrite=T)
use_data (study.info, overwrite=T)





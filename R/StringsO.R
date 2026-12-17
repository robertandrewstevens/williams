## ----strings:attach_packages, warning=FALSE, message=FALSE---------------
# Load the required packages from local library into R session.

library(rattle)   # Weather dataset.
library(stringi)  # The string concat operator %s+%.
library(stringr)  # String manipulation.
library(magrittr) # Pipelines for data processing: %>% %T>% %<>%.

## ----strings:load_sample_data--------------------------------------------
dsname  <- "weather" # Dataset name.
ftype   <- "csv"     # Source dataset file type.
csvname <- dsname %s+% "." %s+% ftype 
ds <- 
  csvname %>%
  system.file(ftype, ., package="rattle") %>%
  readLines()

## ----strings:head_sample_data--------------------------------------------
head(ds)

## ----strings:pattern_matching--------------------------------------------
grep('ENE', ds)
grep('ENE', ds, value=TRUE)

## ----strings:concatenate-------------------------------------------------
"abc" %s+% "def"
"abc" %s+% "def" %s+% "ghi"
c("abc", "def", "ghi", "jkl") %s+% c("mno")
c("abc", "def", "ghi", "jkl") %s+% c("mno", "pqr")
c("abc", "def", "ghi", "jkl") %s+% c("mno", "pqr", "stu", "vwx")

## ----strings:generate_random_text----------------------------------------
stri_rand_lipsum(2)


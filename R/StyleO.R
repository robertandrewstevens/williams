## ----module, echo=FALSE, results="asis"----------------------------------
Module <- sub(".Rnw", "", current_input())
cat(paste0("\\newcommand{\\Module}{", Module, "}"))

## ----echo=FALSE, message=FALSE-------------------------------------------
library(caret) # For Max Kuhn citation.
library(rattle)
library(party)
library(Cubist)

## ----eval=FALSE----------------------------------------------------------
## power_analysis.R

## ----eval=FALSE----------------------------------------------------------
## power_analysis.r

## ----eval=FALSE----------------------------------------------------------
## myFancyPlot.R

## ----eval=FALSE----------------------------------------------------------
## MyFancyPlot.R
## my_fancy_plot.R
## my.fancy.plot.R
## my_fancy_plot.r

## ----eval=FALSE----------------------------------------------------------
## weather.RData

## ----eval=FALSE----------------------------------------------------------
## weather.rdata
## weather.Rdata
## weather.rData

## ----eval=FALSE----------------------------------------------------------
## weather.csv

## ----eval=FALSE----------------------------------------------------------
## weather.CSV

## ----eval=FALSE----------------------------------------------------------
## 00_setup.R
## 10_ingest.R
## 20_observe.R
## 30_process.R
## 40_meta.R
## 50_save.R
## 60_model.R
## 62_rpart.R
## 64_randomForest.R
## 66_xgboost.R
## 68_h20.R
## 72_lm.R
## 74_rpart.R
## 76_mxnet.R
## 80_evaluate.R
## 90_deploy.R
## 99_all.R

## ----eval=FALSE----------------------------------------------------------
## displayPlotAgain()

## ----eval=FALSE----------------------------------------------------------
## DisplayPlotAgain()
## displayplotagain()
## display.plot.again()
## display_plot_again()

## ----eval=FALSE----------------------------------------------------------
## num_frames <- 10

## ----eval=FALSE----------------------------------------------------------
## num.frames <- 10
## numframes  <- 10
## numFrames  <- 10

## ----eval=FALSE----------------------------------------------------------
## # Perform addition.
## 
## addSquares <- function(x, y)
## {
##   return(x^2 + y^2)
## }

## ----eval=FALSE----------------------------------------------------------
## # Perform addition.
## 
## addSquares <- function(first_argument, second_argument)
## {
##   return(first_argument^2 + second_argument^2)
## }

## ----eval=FALSE----------------------------------------------------------
## # How many locations are represented in the dataset.
## 
## ds$location %>%
##   unique() %>%
##   length()
## 
## # Identify variables that have a single value.
## 
## ds[vars] %>%
##   sapply(function(x) all(x == x[1L])) %>%
##   which() %>%
##   names() %T>%
##   print() ->
## constants

## ----eval=FALSE----------------------------------------------------------
## #### Data Wrangling --------------------------------
## 
## ## Normalise Variable Names ----------------
## 
## # Review the names of the dataset columns.
## 
## names(ds)
## 
## # Normalise the dataset variable names and confirm they are as expected.
## 
## names(ds) %<>% rattle::normVarNames() %T>% print()
## 
## ## Specifically Wrangle weatherAUS ----------------
## 
## # Convert the character variable 'date' to a Date data type.
## 
## class(ds$date)
## ds$date %<>% lubridate::ymd() %>% as.Date() %T>% {class(.); print()}

## ----eval=FALSE----------------------------------------------------------
## while (blueSky())
## {
##   openTheWindows()
##   doSomeResearch()
## }
## retireForTheDay()

## ----eval=FALSE----------------------------------------------------------
## while (blueSky()) {
##   openTheWindows()
##   doSomeResearch()
## }
## retireForTheDay()

## ----eval=FALSE----------------------------------------------------------
## while (blueSky())
## {
##   doSomeResearch()
## }
## retireForTheDay()

## ----eval=FALSE----------------------------------------------------------
## while (blueSky())
##   doSomeResearch()
## retireForTheDay()

## ----eval=FALSE----------------------------------------------------------
## while (blueSky()) doSomeResearch()
## retireForTheDay()

## ----eval=FALSE----------------------------------------------------------
## if (TRUE)
## {
##   seed <- 42
## }
## else
## {
##   seed <- 666
## }

## ----eval=FALSE----------------------------------------------------------
## Error: unexpected 'else' in "else"
## 
## > source("examples.R")
## Error in source("examples.R") : tmp.R:5:1: unexpected 'else'
## 4: }
## 5: else
##    ^

## ----eval=FALSE----------------------------------------------------------
## {
##   if (TRUE)
##   {
##     seed <- 42
##   }
##   else
##   {
##     seed <- 666
##   }
## }

## ----eval=FALSE----------------------------------------------------------
## if (TRUE) {
##   seed <- 42
## } else {
##   seed <- 666
## }

## ------------------------------------------------------------------------
window_delete <- function(action, window)
{
    if (action %in% c("quit", "ask"))
    {
        ans <- TRUE
        msg <- "Terminate?"
        if (! dialog(msg))
          ans <- TRUE
        else
          if (action == "quit")
            quit(save="no")
          else
            ans <- FALSE
    }
    return(ans)
}

## ------------------------------------------------------------------------
window_delete <- function(action, window)
{
            if (action %in% c("quit", "ask"))
            {
                        ans <- TRUE
                        msg <- "Terminate?"
                        if (! dialog(msg))
                                ans <- TRUE
                        else
                                if (action == "quit")
                                        quit(save="no")
                                else
                                        ans <- FALSE
            }
            return(ans)
}

## ----eval=FALSE----------------------------------------------------------
## a       <- 42
## another <- 666
## b       <- mean(x)
## brother <- sum(x)/length(x)

## ----eval=FALSE----------------------------------------------------------
## a <- 42
## another <- 666
## b <- mean(x)
## brother <- sum(x)/length(x)

## ----eval=FALSE----------------------------------------------------------
## ds        <- weatherAUS
## names(ds) <- rattle::normVarNames(names(ds))
## ds %>%
##   group_by(location) %>%
##   mutate(rainfall=cumsum(risk_mm)) %>%
##   ggplot(aes(date, rainfall)) +
##   geom_line() +
##   facet_wrap(~location) +
##   theme(axis.text.x=element_text(angle=90))

## ----eval=FALSE----------------------------------------------------------
## ds        <- weatherAUS
## names(ds) <- rattle::normVarNames(names(ds))
## ds                                         %>%
##   group_by(location)                       %>%
##   mutate(rainfall=cumsum(risk_mm))         %>%
##   ggplot(aes(date, rainfall))               +
##   geom_line()                               +
##   facet_wrap(~location)                     +
##   theme(axis.text.x=element_text(angle=90))

## ----eval=FALSE----------------------------------------------------------
## ds        <- weatherAUS
## names(ds) <- rattle::normVarNames(names(ds))
## ds %>%
##   group_by(location) %>%
##   mutate(rainfall=cumsum(risk_mm)) %>%
##   {
##     ggplot(., aes(date, rainfall)) +
##       geom_line() +
##       facet_wrap(~location) +
##       theme(axis.text.x=element_text(angle=90))
##   } %T>%
##   print() ->
## plot_cum_rainfall_by_location

## ------------------------------------------------------------------------
factorial <- function(x)
{
  if (x==1)
  {
    result <- 1
  }
  else
  { 
    result <- x * factorial(x-1)
  }

  return(result)
}

## ------------------------------------------------------------------------
factorial <- function(x)
{
  if (x==1)
  {
    return(1)
  }
  else
  {
    return(x * factorial(x-1))
  }
}

## ----eval=FALSE----------------------------------------------------------
## showDialPlot <- function(label="UseR!",
##                          value=78,
##                          dial.radius=1,
##                          label.cex=3,
##                          label.color="black")
## {
##   ...
## }

## ----eval=FALSE----------------------------------------------------------
## showDialPlot <- function(label="UseR!", value=78, dial.radius=1,
##                          label.cex=3, label.color="black")
## {
##   ...
## }
## 
## showDialPlot <- function(label="UseR!",
##   value=78,
##   dial.radius=1,
##   label.cex=3,
##   label.color="black")
## 
## showDialPlot <- function(
##                   label="UseR!",
##                   value=78,
##                   dial.radius=1,
##                   label.cex=3,
##                   label.color="black"
##                   )

## ----eval=FALSE----------------------------------------------------------
## readr::read_csv(file="data.csv",
##                 skip=1e5,
##                 na=".",
##                 progress=FALSE)

## ----eval=FALSE----------------------------------------------------------
## read.csv(file = "data.csv", skip =
##          1e5, na = ".", progress
##          = FALSE)

## ----eval=FALSE----------------------------------------------------------
## dialPlot(label="UseR!",
##          value=78,
##          dial.radius=1,
##          label.cex=3,
##          label.color="black")

## ----eval=FALSE----------------------------------------------------------
## dialPlot(label="UseR!"
##        , value=78
##        , dial.radius=1
##        , label.cex=3
##        , label.color="black"
##         )

## ----eval=FALSE----------------------------------------------------------
## dialPlot(label="UseR!", value=78, dial.radius=1,
##          label.cex=3, label.color="black")

## ----eval=FALSE----------------------------------------------------------
## library(dplyr)     # Data wranlging, mutate().
## library(lubridate) # Dates and time, ymd_hm().
## library(ggplot2)   # Visualize data.
## 
## ds <- get(dsname) %>%
##   mutate(timestamp=ymd_hm(paste(date, time))) %>%
##   ggplot(aes(timestamp, measure)) +
##   geom_line() +
##   geom_smooth()

## ----eval=FALSE----------------------------------------------------------
## ds <- get(dsname) %>%
##   dplyr::mutate(timestamp=
##                   lubridate::ymd_hm(paste(date, time))) %>%
##   ggplot2::ggplot(ggplot2::aes(timestamp, measure)) +
##   ggplot2::geom_line() +
##   ggplot2::geom_smooth()

## ----eval=FALSE----------------------------------------------------------
## a <- 42
## b <- mean(x)

## ----eval=FALSE----------------------------------------------------------
## a = 42
## b = mean(x)

## ----eval=FALSE----------------------------------------------------------
## ds[vars] %>%
##   sapply(function(x) all(x == x[1L])) %>%
##   which() %>%
##   names() %T>%
##   print() ->
## constants

## ----eval=FALSE----------------------------------------------------------
## constants <-
##   ds[vars] %>%
##   sapply(function(x) all(x == x[1L])) %>%
##   which() %>%
##   names() %T>%
##   print()

## ----eval=FALSE----------------------------------------------------------
## ds[vars] %>%
##   sapply(function(x) all(x == x[1L])) %>%
##   which() %>%
##   names() %T>%
##   print() ->
##   constants

## ----eval=FALSE----------------------------------------------------------
## threshold <- 0.7
## maximum   <- 1.5
## minimum   <- 0.1

## ----eval=FALSE----------------------------------------------------------
## threshold <- 0.7; maximum <- 1.5; minimum <- 0.1

## ----eval=FALSE----------------------------------------------------------
## threshold <- 0.7;
## maximum   <- 1.5;
## minimum   <- 0.1;


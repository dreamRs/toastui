# Format column content

Format column content

## Usage

``` r
grid_format(grid, column, formatter)
```

## Arguments

- grid:

  A table created with
  [`datagrid()`](https://dreamrs.github.io/toastui/reference/datagrid.md).

- column:

  Name of the column to format.

- formatter:

  Either an R function or a JavaScript function wrapped in
  [`JS()`](https://dreamrs.github.io/toastui/reference/toastui-exports.md).

## Value

A `datagrid` htmlwidget.

## Examples

``` r
library(toastui)
library(scales)

# Create some data
data <- data.frame(
  col_num = rnorm(12),
  col_currency = sample(1:1e6, 12, TRUE),
  col_percentage = sample(1:100, 12, TRUE) / 100,
  col_date = sample(Sys.Date() + 0:364, 12),
  col_time = Sys.time() + sample.int(86400 * 365, 12),
  col_logical = sample(c(TRUE, FALSE), 12, TRUE),
  stringsAsFactors = FALSE
)


# Use R functions
datagrid(data, colwidths = "fit") %>% 
  grid_format(
    "col_percentage", label_percent(accuracy = 1)
  ) %>%
  grid_format(
    "col_currency", label_dollar(prefix = "$", big.mark = ",")
  ) %>%
  grid_format(
    "col_num", label_number(accuracy = 0.01)
  ) %>% 
  grid_format(
    "col_date", label_date(format = "%d/%m/%Y")
  ) %>% 
  grid_format(
    "col_time", label_date(format = "%d/%m/%Y %H:%M")
  ) %>% 
  grid_format(
    "col_logical", function(value) {
      lapply(
        X = value,
        FUN = function(x) {
          if (x)
            shiny::icon("check")
          else
            shiny::icon("times")
        }
      )
    }
  )

  

{"x":{"nrow":12,"ncol":6,"data":[[-0.9449120599497581,0.4543415943151341,-0.8552025008083601,-0.286895218789768,0.8949616255194962,0.06730443969208399,-0.1626763372062715,-0.8273101693111616,1.876505621025494,0.7664401988790351,0.9799566955863486,1.321780991628453],[268307,223198,860258,276325,341043,54232,475870,328648,879104,178194,981391,732064],[0.24,0.39,0.9,0.53,0.72,0.26,0.37,0.16,0.51,1,0.33,0.29],["2026-12-24","2027-07-24","2027-02-24","2027-10-02","2027-09-12","2027-05-02","2027-08-04","2027-04-23","2027-01-31","2027-09-14","2027-01-16","2027-07-21"],["2027-11-21T05:07:58Z","2027-03-25T04:41:34Z","2027-05-09T22:02:09Z","2027-09-16T07:50:00Z","2027-04-09T09:38:59Z","2027-03-22T02:53:20Z","2027-08-14T16:07:54Z","2027-03-06T16:40:17Z","2027-03-24T08:13:37Z","2027-05-31T04:49:51Z","2027-06-09T17:24:26Z","2027-03-18T04:23:20Z"],[false,true,false,true,false,true,true,true,false,false,true,false]],"colnames":["col_num","col_currency","col_percentage","col_date","col_time","col_logical"],"coltypes":{"col_num":"numeric","col_currency":"integer","col_percentage":"numeric","col_date":"Date","col_time":"POSIXct","col_logical":"logical"},"options":{"columns":[{"header":"col_num","name":"col_num","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"},"type":"datagrid.renderer.format","options":{"formatted":["-0.94","0.45","-0.86","-0.29","0.89","0.07","-0.16","-0.83","1.88","0.77","0.98","1.32"]}}},{"header":"col_currency","name":"col_currency","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"},"type":"datagrid.renderer.format","options":{"formatted":["$268,307","$223,198","$860,258","$276,325","$341,043","$54,232","$475,870","$328,648","$879,104","$178,194","$981,391","$732,064"]}}},{"header":"col_percentage","name":"col_percentage","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"},"type":"datagrid.renderer.format","options":{"formatted":["24%","39%","90%","53%","72%","26%","37%","16%","51%","100%","33%","29%"]}}},{"header":"col_date","name":"col_date","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"},"type":"datagrid.renderer.format","options":{"formatted":["24/12/2026","24/07/2027","24/02/2027","02/10/2027","12/09/2027","02/05/2027","04/08/2027","23/04/2027","31/01/2027","14/09/2027","16/01/2027","21/07/2027"]}}},{"header":"col_time","name":"col_time","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"},"type":"datagrid.renderer.format","options":{"formatted":["21/11/2027 05:07","25/03/2027 04:41","09/05/2027 22:02","16/09/2027 07:50","09/04/2027 09:38","22/03/2027 02:53","14/08/2027 16:07","06/03/2027 16:40","24/03/2027 08:13","31/05/2027 04:49","09/06/2027 17:24","18/03/2027 04:23"]}}},{"header":"col_logical","name":"col_logical","sortable":true,"align":"center","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"},"type":"datagrid.renderer.format","options":{"formatted":["<i class=\"fas fa-xmark\" role=\"presentation\" aria-label=\"xmark icon\"><\/i>","<i class=\"fas fa-check\" role=\"presentation\" aria-label=\"check icon\"><\/i>","<i class=\"fas fa-xmark\" role=\"presentation\" aria-label=\"xmark icon\"><\/i>","<i class=\"fas fa-check\" role=\"presentation\" aria-label=\"check icon\"><\/i>","<i class=\"fas fa-xmark\" role=\"presentation\" aria-label=\"xmark icon\"><\/i>","<i class=\"fas fa-check\" role=\"presentation\" aria-label=\"check icon\"><\/i>","<i class=\"fas fa-check\" role=\"presentation\" aria-label=\"check icon\"><\/i>","<i class=\"fas fa-check\" role=\"presentation\" aria-label=\"check icon\"><\/i>","<i class=\"fas fa-xmark\" role=\"presentation\" aria-label=\"xmark icon\"><\/i>","<i class=\"fas fa-xmark\" role=\"presentation\" aria-label=\"xmark icon\"><\/i>","<i class=\"fas fa-check\" role=\"presentation\" aria-label=\"check icon\"><\/i>","<i class=\"fas fa-xmark\" role=\"presentation\" aria-label=\"xmark icon\"><\/i>"]}}}],"bodyHeight":"fitToParent","draggable":false,"usageStatistics":false,"contextMenu":null,"rowHeight":"auto"},"theme":"clean","themeOptions":[],"language":"en","languageOptions":[],"filters":false,"rowAttributes":[],"validationInput":false,"dataAsInput":false,"dragInput":false},"evals":["options.columns.0.renderer.type","options.columns.1.renderer.type","options.columns.2.renderer.type","options.columns.3.renderer.type","options.columns.4.renderer.type","options.columns.5.renderer.type"],"jsHooks":[]}

# Use a JavaScript function
datagrid(data) %>% 
  grid_format(
    column = "col_percentage",
    formatter = JS("function(obj) {return (obj.value*100).toFixed(0) + '%';}")
  )

  

{"x":{"nrow":12,"ncol":6,"data":[[-0.9449120599497581,0.4543415943151341,-0.8552025008083601,-0.286895218789768,0.8949616255194962,0.06730443969208399,-0.1626763372062715,-0.8273101693111616,1.876505621025494,0.7664401988790351,0.9799566955863486,1.321780991628453],[268307,223198,860258,276325,341043,54232,475870,328648,879104,178194,981391,732064],[0.24,0.39,0.9,0.53,0.72,0.26,0.37,0.16,0.51,1,0.33,0.29],["2026-12-24","2027-07-24","2027-02-24","2027-10-02","2027-09-12","2027-05-02","2027-08-04","2027-04-23","2027-01-31","2027-09-14","2027-01-16","2027-07-21"],["2027-11-21T05:07:58Z","2027-03-25T04:41:34Z","2027-05-09T22:02:09Z","2027-09-16T07:50:00Z","2027-04-09T09:38:59Z","2027-03-22T02:53:20Z","2027-08-14T16:07:54Z","2027-03-06T16:40:17Z","2027-03-24T08:13:37Z","2027-05-31T04:49:51Z","2027-06-09T17:24:26Z","2027-03-18T04:23:20Z"],[false,true,false,true,false,true,true,true,false,false,true,false]],"colnames":["col_num","col_currency","col_percentage","col_date","col_time","col_logical"],"coltypes":{"col_num":"numeric","col_currency":"integer","col_percentage":"numeric","col_date":"Date","col_time":"POSIXct","col_logical":"logical"},"options":{"columns":[{"header":"col_num","name":"col_num","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"}}},{"header":"col_currency","name":"col_currency","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"}}},{"header":"col_percentage","name":"col_percentage","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"}},"formatter":"function(obj) {return (obj.value*100).toFixed(0) + '%';}"},{"header":"col_date","name":"col_date","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"}}},{"header":"col_time","name":"col_time","sortable":true,"align":"right","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"}}},{"header":"col_logical","name":"col_logical","sortable":true,"align":"center","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"}}}],"bodyHeight":"fitToParent","draggable":false,"usageStatistics":false,"contextMenu":null,"rowHeight":"auto"},"theme":"clean","themeOptions":[],"language":"en","languageOptions":[],"filters":false,"rowAttributes":[],"validationInput":false,"dataAsInput":false,"dragInput":false},"evals":["options.columns.2.formatter"],"jsHooks":[]}

```

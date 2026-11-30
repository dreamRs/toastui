# Render HTMLwidgets in Grid

Create small charts in a column.

## Usage

``` r
grid_sparkline(grid, column, renderer, height = "40px", styles = NULL)
```

## Arguments

- grid:

  A grid created with
  [`datagrid()`](https://dreamrs.github.io/toastui/reference/datagrid.md).

- column:

  Column data are stored and where to render widgets.

- renderer:

  A `function` that will create an HTMLwidget.

- height:

  Height of the row (applies to all table).

- styles:

  A `list` of CSS parameters to apply to the cells where widgets are
  rendered.

## Value

A `datagrid` htmlwidget.

## Examples

``` r

library(toastui)
library(apexcharter)

# Create some fake data
spark <- data.frame(
  month = month.name,
  stringsAsFactors = FALSE
)
# Create a list-columns with data.frames
# from which to create charts
spark$data <- lapply(
  X = seq_len(12),
  FUN = function(x) {
    data.frame(x = 1:10, y = sample(1:30, 10, TRUE))
  }
)

# Create the grid
datagrid(spark) %>%
  grid_columns(
    columns = "month", width = 150
  ) %>%
  grid_sparkline(
    column = "data",
    renderer = function(data) { # this function will render a chart
      apex(data, aes(x, y), type = "area") %>%
        ax_chart(sparkline = list(enabled = TRUE))
    }
  )

  

{"x":{"nrow":12,"ncol":2,"data":[["January","February","March","April","May","June","July","August","September","October","November","December"],[{"x":[1,2,3,4,5,6,7,8,9,10],"y":[8,11,16,11,2,10,11,8,18,22]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[22,17,5,15,5,28,12,6,25,29]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[15,28,17,1,9,20,18,24,16,23]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[30,23,11,26,7,6,21,10,9,22]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[14,29,24,30,3,12,10,10,28,27]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[2,10,7,23,20,12,13,28,16,23]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[26,2,9,10,12,6,13,26,2,2]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[9,1,17,1,28,1,25,18,3,16]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[9,12,29,13,14,28,28,5,8,6]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[27,29,1,20,10,3,18,7,14,10]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[10,15,2,21,6,10,29,7,6,3]},{"x":[1,2,3,4,5,6,7,8,9,10],"y":[4,3,6,4,10,16,7,11,16,13]}]],"colnames":["month","data"],"coltypes":{"month":"character","data":"unknown"},"options":{"columns":[{"header":"month","name":"month","sortable":true,"align":"left","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"}},"width":150},{"header":"data","name":"data","sortable":true,"align":"left","whiteSpace":"normal","renderer":{"styles":{"wordBreak":"normal"},"type":"datagrid.renderer.htmlwidgets","options":{"rendered":["<div id=\"htmlwidget-6f26f0ed0afa75893bea\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-6f26f0ed0afa75893bea\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":8},{\"x\":2,\"y\":11},{\"x\":3,\"y\":16},{\"x\":4,\"y\":11},{\"x\":5,\"y\":2},{\"x\":6,\"y\":10},{\"x\":7,\"y\":11},{\"x\":8,\"y\":8},{\"x\":9,\"y\":18},{\"x\":10,\"y\":22}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-3881588870bf0a0012a2\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-3881588870bf0a0012a2\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":22},{\"x\":2,\"y\":17},{\"x\":3,\"y\":5},{\"x\":4,\"y\":15},{\"x\":5,\"y\":5},{\"x\":6,\"y\":28},{\"x\":7,\"y\":12},{\"x\":8,\"y\":6},{\"x\":9,\"y\":25},{\"x\":10,\"y\":29}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-ef69786467e2ecad0f8b\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-ef69786467e2ecad0f8b\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":15},{\"x\":2,\"y\":28},{\"x\":3,\"y\":17},{\"x\":4,\"y\":1},{\"x\":5,\"y\":9},{\"x\":6,\"y\":20},{\"x\":7,\"y\":18},{\"x\":8,\"y\":24},{\"x\":9,\"y\":16},{\"x\":10,\"y\":23}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-e0da4d653978710b975b\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-e0da4d653978710b975b\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":30},{\"x\":2,\"y\":23},{\"x\":3,\"y\":11},{\"x\":4,\"y\":26},{\"x\":5,\"y\":7},{\"x\":6,\"y\":6},{\"x\":7,\"y\":21},{\"x\":8,\"y\":10},{\"x\":9,\"y\":9},{\"x\":10,\"y\":22}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-25b9ef4348d2c6cf6bff\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-25b9ef4348d2c6cf6bff\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":14},{\"x\":2,\"y\":29},{\"x\":3,\"y\":24},{\"x\":4,\"y\":30},{\"x\":5,\"y\":3},{\"x\":6,\"y\":12},{\"x\":7,\"y\":10},{\"x\":8,\"y\":10},{\"x\":9,\"y\":28},{\"x\":10,\"y\":27}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-91621a5973f5c8092e2d\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-91621a5973f5c8092e2d\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":2},{\"x\":2,\"y\":10},{\"x\":3,\"y\":7},{\"x\":4,\"y\":23},{\"x\":5,\"y\":20},{\"x\":6,\"y\":12},{\"x\":7,\"y\":13},{\"x\":8,\"y\":28},{\"x\":9,\"y\":16},{\"x\":10,\"y\":23}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-ce0e8cbde1bf19288adf\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-ce0e8cbde1bf19288adf\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":26},{\"x\":2,\"y\":2},{\"x\":3,\"y\":9},{\"x\":4,\"y\":10},{\"x\":5,\"y\":12},{\"x\":6,\"y\":6},{\"x\":7,\"y\":13},{\"x\":8,\"y\":26},{\"x\":9,\"y\":2},{\"x\":10,\"y\":2}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-f4b92ea4d3f1c183dccb\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-f4b92ea4d3f1c183dccb\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":9},{\"x\":2,\"y\":1},{\"x\":3,\"y\":17},{\"x\":4,\"y\":1},{\"x\":5,\"y\":28},{\"x\":6,\"y\":1},{\"x\":7,\"y\":25},{\"x\":8,\"y\":18},{\"x\":9,\"y\":3},{\"x\":10,\"y\":16}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-61d4c9337aaf375190d2\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-61d4c9337aaf375190d2\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":9},{\"x\":2,\"y\":12},{\"x\":3,\"y\":29},{\"x\":4,\"y\":13},{\"x\":5,\"y\":14},{\"x\":6,\"y\":28},{\"x\":7,\"y\":28},{\"x\":8,\"y\":5},{\"x\":9,\"y\":8},{\"x\":10,\"y\":6}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-97155859c8045c55bb95\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-97155859c8045c55bb95\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":27},{\"x\":2,\"y\":29},{\"x\":3,\"y\":1},{\"x\":4,\"y\":20},{\"x\":5,\"y\":10},{\"x\":6,\"y\":3},{\"x\":7,\"y\":18},{\"x\":8,\"y\":7},{\"x\":9,\"y\":14},{\"x\":10,\"y\":10}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-609e86c7db527ade6c79\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-609e86c7db527ade6c79\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":10},{\"x\":2,\"y\":15},{\"x\":3,\"y\":2},{\"x\":4,\"y\":21},{\"x\":5,\"y\":6},{\"x\":6,\"y\":10},{\"x\":7,\"y\":29},{\"x\":8,\"y\":7},{\"x\":9,\"y\":6},{\"x\":10,\"y\":3}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>","<div id=\"htmlwidget-bed95d896ae9ca7297c3\" style=\"width:100%;height:40px;\" class=\"apexcharter html-widget\"><\/div>\n<script type=\"application/json\" data-for=\"htmlwidget-bed95d896ae9ca7297c3\">{\"x\":{\"ax_opts\":{\"chart\":{\"type\":\"area\",\"sparkline\":{\"enabled\":true}},\"series\":[{\"name\":\"y\",\"type\":\"area\",\"data\":[{\"x\":1,\"y\":4},{\"x\":2,\"y\":3},{\"x\":3,\"y\":6},{\"x\":4,\"y\":4},{\"x\":5,\"y\":10},{\"x\":6,\"y\":16},{\"x\":7,\"y\":7},{\"x\":8,\"y\":11},{\"x\":9,\"y\":16},{\"x\":10,\"y\":13}]}],\"dataLabels\":{\"enabled\":false},\"stroke\":{\"curve\":\"straight\",\"width\":2},\"yaxis\":{\"decimalsInFloat\":2,\"labels\":{\"style\":{\"colors\":\"#848484\"}}},\"xaxis\":{\"labels\":{\"style\":{\"colors\":\"#848484\"}}}},\"auto_update\":{\"series_animate\":true,\"update_options\":false,\"options_animate\":true,\"options_redrawPaths\":true,\"update_synced_charts\":false},\"sparkbox\":false,\"xaxis\":{\"min\":1,\"max\":10},\"type\":\"area\"},\"evals\":[],\"jsHooks\":[]}<\/script>"],"styles":null}},"className":"datagrid-sparkline-cell"}],"bodyHeight":"fitToParent","draggable":false,"usageStatistics":false,"contextMenu":null,"rowHeight":"40px"},"theme":"clean","themeOptions":[],"language":"en","languageOptions":[],"filters":false,"rowAttributes":[],"validationInput":false,"dataAsInput":false,"dragInput":false},"evals":["options.columns.1.renderer.type"],"jsHooks":[]}
# You can also use package highcharter for example
# by using the following renderer:
# renderer = function(data) {
#   hchart(data, type = "area", hcaes(x, y)) %>%
#     hc_add_theme(hc_theme_sparkline())
# }
```

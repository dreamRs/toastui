
# Input handlers ----------------------------------------------------------

coltypes <- list(zip = "character", flag = "character", n = "integer", x = "numeric", d = "Date")
rows <- list(
  list(zip = "01200", flag = "T", n = 1L, x = 1.5, d = "2024-01-02", rowKey = 0L),
  list(zip = "75001", flag = NULL, n = NULL, x = 2, d = NULL, rowKey = 1L)
)

edited <- toastui:::input_datagrid_edit(list(
  data = rows,
  colnames = list("zip", "flag", "n", "x", "d"),
  coltypes = coltypes
))
expect_inherits(edited, "data.frame")
expect_identical(names(edited), c("zip", "flag", "n", "x", "d", "rowKey"))
expect_identical(edited$zip, c("01200", "75001"))
expect_identical(edited$flag, c("T", NA))
expect_identical(edited$n, c(1L, NA))
expect_identical(edited$x, c(1.5, 2))
expect_identical(edited$d, as.Date(c("2024-01-02", NA)))
expect_null(toastui:::input_datagrid_edit(list(data = list(), colnames = list("a"))))

# without coltypes: same behavior as before
edited <- toastui:::input_datagrid_edit(list(
  data = rows,
  colnames = list("zip", "x")
))
expect_identical(edited$x, c(1.5, 2))

# row selection with missing values
selected <- toastui:::input_datagrid_row_selection(list(
  selected = rows,
  colnames = list("zip", "flag", "n", "x", "d"),
  coltypes = coltypes,
  returnValue = "data"
))
expect_identical(nrow(selected), 2L)
expect_identical(names(selected), c("zip", "flag", "n", "x", "d"))

expect_identical(
  toastui:::input_datagrid_row_selection(list(selected = rows, returnValue = "index")),
  c(1, 2)
)

# validation without errors
expect_null(toastui:::input_datagrid_validation(list(list(rowKey = 0L, errors = list()))))


# datagrid ----------------------------------------------------------------

grid_ <- datagrid(rolling_stones_50)
expect_true("contextMenu" %in% names(grid_$x$options))
expect_null(grid_$x$options$contextMenu)
expect_identical(grid_$x$coltypes$Year, "integer")

grid_ <- datagrid(rolling_stones_50, contextmenu = list(list(list(name = "export"))))
expect_true(is.list(grid_$x$options$contextMenu))

grid_ <- datagrid(rolling_stones_50, contextmenu = TRUE)
expect_false("contextMenu" %in% names(grid_$x$options))


# grid_editor -------------------------------------------------------------

grid_ <- datagrid(rolling_stones_50) %>% grid_editor(column = "Year", type = "number")
year_col <- grid_$x$options$columns[[which(grid_$x$colnames == "Year")]]
expect_identical(year_col$validation$dataType, "number")
expect_null(year_col$validation$type)

grid_ <- datagrid(rolling_stones_50) %>% grid_editor_opts(session = NULL)
expect_null(grid_$x$updateEditOnClick)


# grid_selection_row ------------------------------------------------------

grid_ <- datagrid(rolling_stones_50, rowHeaders = list("rowNum")) %>%
  grid_selection_row(inputId = "ID")
expect_identical(length(grid_$x$options$rowHeaders), 2L)
expect_identical(grid_$x$options$rowHeaders[[1]], "rowNum")


# grid_summary ------------------------------------------------------------

grid_ <- datagrid(rolling_stones_50) %>%
  grid_summary(columns = c("Year", "Number"), stat = "avg", digits = 2, label = "Moyenne d'année")
expect_true(grepl("toFixed(2)", grid_$x$options$summary$columnContent$Number$template, fixed = TRUE))
expect_true(grepl("d\\'année", grid_$x$options$summary$columnContent$Year$template, fixed = TRUE))


# genId doesn't modify random seed ----------------------------------------

set.seed(42)
seed <- .Random.seed
ids <- toastui:::genId(n = 3)
expect_identical(.Random.seed, seed)
expect_identical(length(unique(ids)), 3L)
grid_ <- datagrid(rolling_stones_50) %>% grid_style_row(Year > 1970, background = "red")
expect_identical(.Random.seed, seed)


# grid_style_column -------------------------------------------------------

grid_ <- datagrid(data.frame(a = 1:3)) %>%
  grid_style_column(
    column = "a",
    background = c("red", "blue", "green"),
    color = c("white", "black", "yellow")
  )
expect_identical(length(grid_$x$cellClass), 3L)

expect_identical(toastui:::js_string("a'b\\c\nd"), "'a\\'b\\\\c\\nd'")


# Event attribute in datagridEdit input -----------------------------------

payload <- list(
  data = rows,
  colnames = list("zip", "flag", "n", "x", "d"),
  coltypes = coltypes
)
expect_identical(
  attr(toastui:::input_datagrid_edit(c(payload, list(event = "init"))), "event"),
  "init"
)
expect_identical(
  attr(toastui:::input_datagrid_edit(c(payload, list(event = "edit"))), "event"),
  "edit"
)
expect_identical(
  attr(toastui:::input_datagrid_edit(payload), "event"),
  NA_character_
)

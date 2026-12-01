
#' @importFrom shiny registerInputHandler
.onLoad <- function(...) {
  registerInputHandler("datagridRowSelection", input_datagrid_row_selection, force = TRUE)
  registerInputHandler("datagridCellSelection", input_datagrid_cell_selection, force = TRUE)
  registerInputHandler("datagridEdit", input_datagrid_edit, force = TRUE)
  registerInputHandler("datagridValidation", input_datagrid_validation, force = TRUE)
}



# Input handlers ----------------------------------------------------------

input_datagrid_row_selection <- function(data, ...) {
  if (is.null(data) || is.null(data$selected))
    return(NULL)
  if (identical(data$returnValue, "data")) {
    rows_to_df(
      rows = data$selected,
      colnames = unlist(data$colnames),
      coltypes = data$coltypes
    )
  } else {
    unlist(lapply(data$selected, `[[`, "rowKey")) + 1
  }
}

input_datagrid_cell_selection <- function(data, ...) {
  if (is.null(data) || is.null(data$selected))
    return(NULL)
  start <- unlist(data$selected$start) + 1
  end <- unlist(data$selected$end) + 1
  data.frame(
    rows = c(start[1], end[1]),
    cols = c(start[2], end[2])
  )
}

input_datagrid_edit <- function(data, ...) {
  if (is.null(data) || is.null(data$data))
    return(NULL)
  res <- rows_to_df(
    rows = data$data,
    colnames = c(unlist(data$colnames), "rowKey"),
    coltypes = data$coltypes
  )
  if (!is.null(res))
    attr(res, "event") <- if (is.null(data$event)) NA_character_ else as.character(data$event)
  res
}

input_datagrid_validation <- function(data, ...) {
  if (is.null(data) || length(data) < 1)
    return(NULL)
  do.call("rbind", lapply(
    X = data,
    FUN = function(x) {
      if (length(x$errors) < 1)
        return(NULL)
      data.frame(
        row = x$rowKey + 1,
        column = vapply(x$errors, FUN = `[[`, "columnName", FUN.VALUE = character(1)),
        error = vapply(x$errors, FUN = function(x) {
          x$errorInfo[[1]]$code
        }, FUN.VALUE = character(1)),
        stringsAsFactors = FALSE
      )
    }
  ))
}



# Helpers -----------------------------------------------------------------

#' Convert rows received from JavaScript (list of named lists) to a data.frame
#'
#' Missing values (`null` in JSON, so `NULL` in R) are converted to `NA`, and
#' columns are converted back to their original type when known, to avoid
#' `type.convert()` altering values like `"01200"` or `"T"`.
#'
#' @noRd
#' @importFrom utils type.convert
rows_to_df <- function(rows, colnames, coltypes = NULL) {
  colnames <- as.character(colnames)
  present <- unique(unlist(lapply(rows, names), use.names = FALSE))
  colnames <- colnames[colnames %in% present]
  if (length(rows) < 1 || length(colnames) < 1) {
    return(NULL)
  }
  columns <- lapply(
    X = setNames(colnames, colnames),
    FUN = function(nm) {
      values <- lapply(rows, function(row) {
        value <- row[[nm]]
        if (is.null(value) || length(value) < 1) NA else value[[1]]
      })
      values <- unlist(values, use.names = FALSE)
      convert_column(values, type = coltypes[[nm]])
    }
  )
  data.frame(columns, stringsAsFactors = FALSE, check.names = FALSE)
}

convert_column <- function(x, type = NULL) {
  if (is.null(type))
    type <- "unknown"
  type <- as.character(type)[1]
  if (all(is.na(x)) && !type %in% c("character", "factor", "logical", "integer", "numeric"))
    return(x)
  converted <- tryCatch(
    expr = suppressWarnings(switch(
      type,
      "character" = as.character(x),
      "factor" = as.character(x),
      "logical" = as.logical(x),
      "integer" = {
        num <- as.numeric(x)
        if (all(is.na(num) | num == round(num))) as.integer(num) else num
      },
      "numeric" = as.numeric(x),
      "Date" = as.Date(substr(as.character(x), 1, 10)),
      "POSIXct" = as.POSIXct(
        as.character(x),
        tz = "UTC",
        tryFormats = c(
          "%Y-%m-%dT%H:%M:%OSZ",
          "%Y-%m-%dT%H:%M:%OS",
          "%Y-%m-%d %H:%M:%OS",
          "%Y-%m-%d %H:%M",
          "%Y-%m-%d"
        )
      ),
      type.convert(x, as.is = TRUE)
    )),
    error = function(e) x
  )
  if (type %in% c("Date", "POSIXct") && any(is.na(converted) & !is.na(x))) {
    # Could not parse some values (e.g. custom datepicker format): keep them as is
    return(x)
  }
  converted
}

import "widgets";

// From Friss tuto (https://github.com/FrissAnalytics/shinyJsTutorials/blob/master/tutorials/tutorial_03.Rmd)
export function getWidget(id) {
  // Get the HTMLWidgets object
  var htmlWidgetsObj = HTMLWidgets.find("#" + id);

  // Use the getWidget method we created to get the underlying widget
  var widgetObj;

  if (typeof htmlWidgetsObj != "undefined") {
    widgetObj = htmlWidgetsObj.getWidget();
  }

  return widgetObj;
}

export function getConfig(id) {
  var htmlWidgetsObj = HTMLWidgets.find("#" + id);
  var configObj;
  if (typeof htmlWidgetsObj != "undefined") {
    configObj = htmlWidgetsObj.getConfig();
  }
  return configObj;
}

// Add a <style> tag in <head>.
// If an id is provided, an existing tag with same id is replaced
// (avoids accumulating tags each time a widget is re-rendered in Shiny).
export function addStyle(styles, id) {
  var css;
  if (typeof id === "string") {
    css = document.getElementById(id);
    if (css !== null) {
      css.textContent = styles;
      return;
    }
  }
  css = document.createElement("style");
  css.type = "text/css";
  if (typeof id === "string") {
    css.id = id;
  }
  css.appendChild(document.createTextNode(styles));
  document.getElementsByTagName("head")[0].appendChild(css);
}

// Send grid's data (all and filtered) to Shiny
// `event` describes what triggered the update: "init", "edit", "sort", "filter",
// "drop" or "proxy-*" (data modified from the server with a proxy method).
export function sendGridData(grid, id, config, event) {
  if (!HTMLWidgets.shinyMode || typeof grid === "undefined" || typeof config === "undefined") {
    return;
  }
  Shiny.setInputValue(id + "_data:datagridEdit", {
    data: grid.getData(),
    colnames: config.colnames,
    coltypes: config.coltypes,
    event: event,
  }, {priority: "event"});
  Shiny.setInputValue(id + "_data_filtered:datagridEdit", {
    data: grid.getFilteredData(),
    colnames: config.colnames,
    coltypes: config.coltypes,
    event: event,
  }, {priority: "event"});
}

export function rescale(x, from, to) {
  return ((x - from[0]) / (from[1] - from[0])) * (to[1] - to[0]) + to[0];
}

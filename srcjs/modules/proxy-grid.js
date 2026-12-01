import "widgets";
import * as utils from "./utils";

export function ProxyGrid() {
  if (HTMLWidgets.shinyMode) {
    Shiny.addCustomMessageHandler(
      "proxy-toastui-grid-custom",
      function (obj) {
        var grid = utils.getWidget(obj.id);
        if (typeof grid != "undefined") {
          var method = grid[obj.data.method];
          if (typeof method !== "function") {
            console.warn("datagrid proxy: unknown method '" + obj.data.method + "'.");
            return;
          }
          var args = obj.data.options;
          if (typeof args === "undefined" || args === null) {
            args = [];
          } else if (!Array.isArray(args)) {
            args = [args];
          }
          // Call method with grid as `this`
          method.apply(grid, args);
          var config = utils.getConfig(obj.id);
          if (config.dataAsInput === true) {
            utils.sendGridData(grid, obj.id, config, "proxy-custom");
          }
        }
      }
    );
    Shiny.addCustomMessageHandler(
      "proxy-toastui-grid-set-column-values",
      function (obj) {
        var grid = utils.getWidget(obj.id);
        if (typeof grid != "undefined") {
          grid.setColumnValues(
            obj.data.columnName,
            obj.data.columnValue,
            obj.data.checkCellState
          );
          var config = utils.getConfig(obj.id);
          if (config.dataAsInput === true) {
            utils.sendGridData(grid, obj.id, config, "proxy-set-column-values");
          }
        }
      }
    );
    Shiny.addCustomMessageHandler(
      "proxy-toastui-grid-set-row",
      function (obj) {
        var grid = utils.getWidget(obj.id);
        if (typeof grid != "undefined") {
          grid.setRow(
            obj.data.rowKey,
            obj.data.row
          );
          var config = utils.getConfig(obj.id);
          if (config.dataAsInput === true) {
            utils.sendGridData(grid, obj.id, config, "proxy-set-row");
          }
        }
      }
    );
    Shiny.addCustomMessageHandler(
      "proxy-toastui-grid-add-rows",
      function (obj) {
        var grid = utils.getWidget(obj.id);
        if (typeof grid != "undefined") {
          const data = [];
          for (let i = 0; i < obj.data.nrow; i += 1) {
            const row = {};
            for (let j = 0; j < obj.data.ncol; j += 1) {
              row[obj.data.colnames[j]] = obj.data.data[j][i];
            }
            data.push(row);
          }
          grid.appendRows(data, true);
          var config = utils.getConfig(obj.id);
          if (config.dataAsInput === true) {
            utils.sendGridData(grid, obj.id, config, "proxy-add-rows");
          }
        }
      }
    );
    Shiny.addCustomMessageHandler(
      "proxy-toastui-grid-delete-rows",
      function (obj) {
        var grid = utils.getWidget(obj.id);
        if (typeof grid != "undefined") {
          const idx = obj.data.rowKey;
          for (let i = 0; i < idx.length; i += 1) {
            grid.removeRow(idx[i]);
          }
          var config = utils.getConfig(obj.id);
          if (config.dataAsInput === true) {
            utils.sendGridData(grid, obj.id, config, "proxy-delete-rows");
          }
        }
      }
    );
  }
}

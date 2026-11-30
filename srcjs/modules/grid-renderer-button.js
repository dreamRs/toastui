export class DatagridButtonRenderer {
  constructor(props) {
    const el = document.createElement("button");
    const width = props.columnInfo.renderer.options.width;
    const status = props.columnInfo.renderer.options.status;
    el.type = "button";
    el.style.width = width;
    el.style.padding = "5px 0";
    el.style.boxSizing = "border-box";
    el.classList.add("btn");
    el.classList.add("btn-datagrid-column");
    el.classList.add("btn-sm");
    el.classList.add("btn-" + status);

    this.el = el;
    this.render(props);
  }

  getElement() {
    return this.el;
  }

  render(props) {
    const options = props.columnInfo.renderer.options;
    // `label` and `icon` are defined server-side and can contain HTML,
    // cell values may come from users and are inserted as text.
    var html = options.hasOwnProperty("icon") ? options.icon + " " : "";
    var text = null;
    if (options.hasOwnProperty("label")) {
      html += String(options.label);
    } else {
      text = String(props.value);
    }
    const inputId = props.columnInfo.renderer.options.inputId;
    this.el.onclick = function () {
      if (HTMLWidgets.shinyMode) {
        Shiny.setInputValue(inputId, String(props.value), {priority: "event"});
      }
    };
    this.el.innerHTML = html;
    if (text !== null) {
      this.el.appendChild(document.createTextNode(text));
    }
  }
}

export class DatagridFormatRenderer {
  constructor(props) {
    const el = document.createElement("div");
    el.style.padding = "4px 5px";
    this.el = el;
    this.render(props);
  }

  getElement() {
    return this.el;
  }

  render(props) {
    var formatted = props.columnInfo.renderer.options.formatted;
    if (formatted !== null && typeof formatted == "object") {
      formatted = formatted[props.rowKey];
    }
    // rows added after rendering (e.g. with grid_proxy_add_row()) have no formatted value
    if (typeof formatted === "undefined" || formatted === null) {
      formatted = props.value === null || typeof props.value === "undefined" ? "" : String(props.value);
      this.el.textContent = formatted;
      return;
    }
    this.el.innerHTML = formatted;
  }
}

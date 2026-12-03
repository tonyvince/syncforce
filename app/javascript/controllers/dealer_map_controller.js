import { Controller } from "@hotwired/stimulus"

// Draws dealers as markers on a Google GeoChart.
// <div data-controller="dealer-map" data-dealer-map-markers-value="[[lat, long, name], ...]">
const LOADER_URL = "https://www.gstatic.com/charts/loader.js"
const FALLBACK_MARKER = [47.391180, 8.507950, "On AG"]
// Pinned: the "current" release (51) throws while drawing a GeoChart; frozen 50 works. Retry "current" later.
const CHARTS_VERSION = "50"

// google.charts.load may only run once per page, and Turbo keeps the page alive between visits.
let chartsReady

function loadGoogleCharts(mapsApiKey) {
  chartsReady ||= new Promise((resolve, reject) => {
    const script = document.createElement("script")
    script.src = LOADER_URL
    const settings = mapsApiKey ? { packages: ["geochart"], mapsApiKey } : { packages: ["geochart"] }
    script.onload = () => google.charts.load(CHARTS_VERSION, settings).then(resolve)
    script.onerror = reject
    document.head.appendChild(script)
  })
  return chartsReady
}

export default class extends Controller {
  static values = { markers: Array, apiKey: String }

  async connect() {
    await loadGoogleCharts(this.apiKeyValue)
    if (!this.element.isConnected) return

    const markers = this.markersValue.length ? this.markersValue : [FALLBACK_MARKER]
    const rows = markers.map(([lat, long, name]) => [Number(lat), Number(long), name])
    const data = google.visualization.arrayToDataTable([["Lat", "Long", "Name"], ...rows])

    this.chart = new google.visualization.GeoChart(this.element)
    this.chart.draw(data, {
      region: "auto",
      displayMode: "markers",
      colorAxis: { colors: ["green", "blue"] }
    })
  }

  disconnect() {
    this.chart?.clearChart()
  }
}

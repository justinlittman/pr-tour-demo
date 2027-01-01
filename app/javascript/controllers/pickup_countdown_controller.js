import { Controller } from "@hotwired/stimulus"

// Shows how long is left to collect a held book, in the page's language, refreshed each minute.
export default class extends Controller {
  static targets = ["remaining"]
  static values = { expiresAt: String }

  connect() {
    this.format = new Intl.RelativeTimeFormat(document.documentElement.lang || "en", { numeric: "auto" })
    this.render()
    this.timer = setInterval(() => this.render(), 60_000)
  }

  disconnect() {
    clearInterval(this.timer)
  }

  render() {
    const minutes = Math.floor((Date.parse(this.expiresAtValue) - Date.now()) / 60_000)
    if (minutes <= 0) {
      this.remainingTarget.textContent = ""
      return
    }
    const [value, unit] =
      minutes >= 1440 ? [Math.floor(minutes / 1440), "day"]
      : minutes >= 60 ? [Math.floor(minutes / 60), "hour"]
      : [minutes, "minute"]
    this.remainingTarget.textContent = `(${this.format.format(value, unit)})`
  }
}

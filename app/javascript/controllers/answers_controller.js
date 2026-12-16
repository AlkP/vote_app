import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.updateIcons()
  }

  fillYes(event) {
    const row = event.currentTarget.closest("tr")
    const selects = row.querySelectorAll("select")
    selects.forEach(select => {
      select.value = "yes"
      select.className = "form-select form-select-sm bg-success bg-opacity-25"
    })
    this.updateIconsForRow(row)
  }

  clear(event) {
    const row = event.currentTarget.closest("tr")
    const selects = row.querySelectorAll("select")
    selects.forEach(select => {
      select.value = ""
      select.className = "form-select form-select-sm "
    })
    this.updateIconsForRow(row)
  }

  change(event) {
    const select = event.target
    const row = select.closest("tr")
    if (select.value === "yes") {
      select.className = "form-select form-select-sm bg-success bg-opacity-25"
    } else if (select.value === "no") {
      select.className = "form-select form-select-sm bg-danger bg-opacity-25"
    } else if (select.value === "neutral") {
      select.className = "form-select form-select-sm bg-secondary bg-opacity-25"
    } else {
      select.className = "form-select form-select-sm "
    }
    this.updateIconsForRow(row)
  }

  updateIcons() {
    const rows = this.element.querySelectorAll("tbody tr")
    rows.forEach(row => this.updateIconsForRow(row))
  }

  updateIconsForRow(row) {
    const selects = row.querySelectorAll("select")
    const indicator = row.querySelector(".row-indicator")
    if (!indicator) return

    let hasAnyAnswer = false
    selects.forEach(select => {
      if (select.value && select.value !== "") {
        hasAnyAnswer = true
      }
    })

    if (hasAnyAnswer) {
      indicator.innerHTML = '<span role="button" data-action="click->answers#clear" class="text-danger fw-bold fs-5" title="Сбросить все ответы">❌</span>'
    } else {
      indicator.innerHTML = '<span role="button" data-action="click->answers#fillYes" class="text-success fw-bold fs-5" title="Заполнить все ЗА">✅</span>'
    }
  }
}

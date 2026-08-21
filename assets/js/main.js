(function () {
  var toggle = document.querySelector(".menu-toggle");
  var links = document.querySelector(".nav-links");
  if (toggle && links) {
    toggle.addEventListener("click", function () {
      var open = links.classList.toggle("open");
      toggle.setAttribute("aria-expanded", open ? "true" : "false");
    });
  }

  var year = document.getElementById("year");
  if (year) year.textContent = String(new Date().getFullYear());

  var box = document.getElementById("lightbox");
  var boxImg = document.getElementById("lightbox-img");
  var boxCap = document.getElementById("lightbox-cap");
  if (box && boxImg) {
    document.querySelectorAll("[data-lightbox]").forEach(function (el) {
      el.addEventListener("click", function (e) {
        e.preventDefault();
        boxImg.src = el.getAttribute("href");
        boxImg.alt = el.getAttribute("data-caption") || "";
        if (boxCap) boxCap.textContent = el.getAttribute("data-caption") || "";
        box.classList.add("open");
      });
    });
    box.addEventListener("click", function () {
      box.classList.remove("open");
      boxImg.src = "";
    });
    document.addEventListener("keydown", function (e) {
      if (e.key === "Escape") box.classList.remove("open");
    });
  }

  var form = document.getElementById("join-form");
  if (form) {
    form.addEventListener("submit", function (e) {
      e.preventDefault();
      var data = new FormData(form);
      var body = [
        "Name: " + (data.get("name") || ""),
        "City: " + (data.get("city") || ""),
        "Phone: " + (data.get("phone") || ""),
        "Interest: " + (data.get("interest") || ""),
        "",
        data.get("message") || ""
      ].join("\n");
      var url =
        "mailto:advocatekhanllb@gmail.com?subject=" +
        encodeURIComponent("NMTF membership / enquiry") +
        "&body=" +
        encodeURIComponent(body);
      window.location.href = url;
    });
  }
})();

// Concern finder: chips highlight the matching service and explain it.
(function () {
  var chips = document.querySelectorAll(".chip");
  var result = document.getElementById("finderResult");
  if (!chips.length || !result) return;
  chips.forEach(function (chip) {
    chip.setAttribute("aria-pressed", "false");
    chip.addEventListener("click", function () {
      chips.forEach(function (c) { c.setAttribute("aria-pressed", "false"); });
      document.querySelectorAll(".svc.highlight").forEach(function (s) { s.classList.remove("highlight"); });
      chip.setAttribute("aria-pressed", "true");
      var target = document.getElementById(chip.getAttribute("data-target"));
      if (target) target.classList.add("highlight");

      var msg = chip.getAttribute("data-msg") || "";
      var page = chip.getAttribute("data-page") || "";
      var isSafePath = page.charAt(0) === "/" && page.charAt(1) !== "/";

      var svcLink = document.createElement("a");
      svcLink.href = isSafePath ? page : "#services";
      svcLink.textContent = isSafePath ? "Learn more about this service" : "See this service below";

      var callLink = document.createElement("a");
      callLink.href = "tel:+12814138063";
      callLink.textContent = "call (281) 413-8063";

      result.replaceChildren(
        document.createTextNode(msg + " "),
        svcLink,
        document.createTextNode(" or "),
        callLink,
        document.createTextNode(".")
      );
    });
  });
})();

// FAQ accordion
(function () {
  document.querySelectorAll(".faq button").forEach(function (btn) {
    btn.addEventListener("click", function () {
      var item = btn.closest(".faq");
      var open = item.classList.contains("open");
      document.querySelectorAll(".faq.open").forEach(function (f) {
        f.classList.remove("open");
        f.querySelector("button").setAttribute("aria-expanded", "false");
      });
      if (!open) {
        item.classList.add("open");
        btn.setAttribute("aria-expanded", "true");
      }
    });
  });
})();

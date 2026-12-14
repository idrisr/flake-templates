(() => {
  const modes = ["system", "light", "dark"];
  const labels = { system: "auto", light: "light", dark: "dark" };
  let mode = "system";

  function apply(value) {
    mode = modes.includes(value) ? value : "system";
    if (mode === "system") {
      document.documentElement.removeAttribute("data-theme");
    } else {
      document.documentElement.dataset.theme = mode;
    }
    const button = document.getElementById("theme-toggle");
    if (button) {
      button.textContent = `Theme: ${labels[mode]}`;
      const next = modes[(modes.indexOf(mode) + 1) % modes.length];
      button.setAttribute("aria-label", `Theme: ${labels[mode]}. Switch to ${labels[next]} theme`);
    }
  }

  try {
    apply(localStorage.getItem("theme"));
  } catch {
    apply("system");
  }

  document.addEventListener("DOMContentLoaded", () => {
    const button = document.getElementById("theme-toggle");
    if (!button) return;
    apply(mode);
    button.hidden = false;
    button.addEventListener("click", () => {
      apply(modes[(modes.indexOf(mode) + 1) % modes.length]);
      try {
        localStorage.setItem("theme", mode);
      } catch {
        // Theme switching still works when browser storage is unavailable.
      }
    });
  });

  window.addEventListener("storage", (event) => {
    if (event.key === "theme" || event.key === null) apply(event.newValue);
  });
})();

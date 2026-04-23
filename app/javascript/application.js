// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import Rails from "@rails/ujs"
Rails.start()
document.addEventListener("DOMContentLoaded", () => {
  const radios = document.querySelectorAll(".star-radio");

  radios.forEach(radio => {
    radio.addEventListener("change", () => {
      const selectedValue = parseInt(radio.value);

      for (let i = 1; i <= 5; i++) {
        const icon = document.getElementById(`star-icon-${i}`);
        icon.className = i <= selectedValue ? "fas fa-star" : "far fa-star";
      }
    });
  });
});
document.addEventListener("DOMContentLoaded", () => {
  const form = document.querySelector("form");
  const progressText = document.querySelector("#progress-text");

  if (!form || !progressText) return;

  form.addEventListener("input", () => {
    const requiredFields = [
      "recipe_title",
      "recipe_category",
      "recipe_description",
      "recipe_ingredients",
      "recipe_steps",
      "recipe_image" // if file input has this id
    ];

    let filled = 0;

    requiredFields.forEach(id => {
      const field = document.getElementById(id);
      if (field) {
        if (field.type === "file") {
          if (field.files.length > 0) filled++;
        } else if (field.value.trim() !== "") {
          filled++;
        }
      }
    });

    const percent = Math.round((filled / requiredFields.length) * 100);
    progressText.textContent = `Progression : ${percent}%`;
  });
});

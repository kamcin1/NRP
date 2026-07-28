$(document).ready(function () {
    /* ===== Sort Buttons ===== */
    $(".tourSort button").on("click", function () {
      $(".tourSort button").removeClass("active");
      $(this).addClass("active");
    });
  
    /* ===== Accordion (works for BOTH old and new markup) ===== */
    $(document).on("click", ".accordionHead, .filterHead", function () {
      const parent = $(this).closest(".filterAccordion");
      parent.toggleClass("open");
      parent.find(".accordionBody, .filterBody").stop(true, true).slideToggle(200);
    });
  
    /* ===== Price Range (double slider) ===== */
    const minVal = 1000000;
    const maxVal = 100000000;
    const step = 1000000;
  
    const $minRange = $("#minPrice");
    const $maxRange = $("#maxPrice");
    const $progress = $(".priceProgress");
  
    // only run if price inputs exist on the page
    if ($minRange.length && $maxRange.length) {
      $minRange.attr({ min: minVal, max: maxVal, step, value: minVal });
      $maxRange.attr({ min: minVal, max: maxVal, step, value: maxVal });
  
      function formatPrice(num) {
        return num.toLocaleString("fa-IR");
      }
  
      function updatePrice() {
        let min = parseInt($minRange.val(), 10);
        let max = parseInt($maxRange.val(), 10);
  
        if (min > max - step) min = max - step;
        if (max < min + step) max = min + step;
  
        $minRange.val(min);
        $maxRange.val(max);
  
        $("#minPriceText").text(formatPrice(min));
        $("#maxPriceText").text(formatPrice(max));
  
        const range = maxVal - minVal;
        const left = ((min - minVal) / range) * 100;
        const right = ((max - minVal) / range) * 100;
  
        // RTL-friendly progress bar
        $progress.css({
          right: left + "%",
          left: 100 - right + "%",
        });
      }
  
      updatePrice();
      $minRange.on("input", updatePrice);
      $maxRange.on("input", updatePrice);
    }
  
    /* ===== City Select -> Badges ===== */
    $(document).on("change", ".citySelect", function () {
      const selectedCity = $(this).val();
      const $container = $(this).siblings(".selectedCities");
  
      if (!selectedCity) return;
  
      // prevent duplicates
      if ($container.find(`.cityBadge[data-city="${selectedCity}"]`).length) {
        $(this).val("");
        return;
      }
  
      const badge = `
        <div class="cityBadge" data-city="${selectedCity}">
          <i class="bx bx-x"></i>
          <span>${selectedCity}</span>
        </div>
      `;
  
      $container.append(badge);
      $(this).val("");
    });
  
    $(document).on("click", ".cityBadge i", function () {
      $(this).closest(".cityBadge").remove();
    });

    $(document).on("click", ".resFlightButton , .proceedBtn", function (e) {
      e.preventDefault();
      console.log("clicked")
      $(".flightPopUpDeatail").addClass("active");
    });

    $(document).on("click", ".popUpCloseBtn", function (e) {
      e.preventDefault();
      $(".flightPopUpDeatail").removeClass("active");
    });

  });
  
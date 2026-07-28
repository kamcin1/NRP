$(document).ready(function () {
    $(".hotelSort button").on("click", function () {
        $(".hotelSort button").removeClass("active");
        $(this).addClass("active");
    });

    // ###########################################

    $(".filterAccordion").find(".filterBody").slideToggle(200);
    $(".hotelFilter .filterHead").on("click", function () {
      const parent = $(this).closest(".filterAccordion");
      parent.toggleClass("open");
      parent.find(".filterBody").slideToggle(200);
    });

    // ###########################################

    const minVal = 1000000;
    const maxVal = 100000000;
    const step = 1000000;

    const $minRange = $("#minPrice");
    const $maxRange = $("#maxPrice");
    const $progress = $(".priceProgress");

    $minRange.attr({ min: minVal, max: maxVal, step, value: minVal });
    $maxRange.attr({ min: minVal, max: maxVal, step, value: maxVal });

    updatePrice();

    function formatPrice(num) {
      return num.toLocaleString("fa-IR");
    }

    function updatePrice() {
      let min = parseInt($minRange.val());
      let max = parseInt($maxRange.val());

      if (min > max - step) min = max - step;
      if (max < min + step) max = min + step;

      $minRange.val(min);
      $maxRange.val(max);

      $("#minPriceText").text(formatPrice(min));
      $("#maxPriceText").text(formatPrice(max));

      const range = maxVal - minVal;
      const left = ((min - minVal) / range) * 100;
      const right = ((max - minVal) / range) * 100;

      $progress.css({
        right: left + "%",
        left: 100 - right + "%",
      });
    }

    $minRange.on("input", updatePrice);
    $maxRange.on("input", updatePrice);

    // ###########################################

    $('.hotelCollapseHead').closest(".hotelCollapse").find(".hotelCollapseBody").slideUp(200);

    $(".citySelect").on("change", function () {
      let selectedCity = $(this).val();
      let container = $(this).siblings(".selectedCities");

      if (container.find(`.cityBadge[data-city="${selectedCity}"]`).length > 0) {
        $(this).val(""); 
        return;
      }

      let badge = `
        <div class="cityBadge" data-city="${selectedCity}">
          <i class="bx bx-x"></i>
          <span>${selectedCity}</span>
        </div>
      `;

      container.append(badge);

      $(this).val("");
    });

    $(document).on("click", ".cityBadge i", function () {
      $(this).closest(".cityBadge").remove();
    });
});

$(document).on("click", ".hotelCollapseHead", function () {
    const $collapse = $(this).closest(".hotelCollapse");
    const $body = $collapse.find(".hotelCollapseBody");

    if ($collapse.hasClass("open")) {
      $collapse.removeClass("open");
      $body.slideUp(200);
      $(this).attr("aria-expanded", "false");
      $body.attr("aria-hidden", "true");
    } else {
      $collapse.addClass("open");
      $body.slideDown(200);
      $(this).attr("aria-expanded", "true");
      $body.attr("aria-hidden", "false");
    }
});
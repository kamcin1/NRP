$(document).ready(function () {
    $(document).on("click", "#HOTEL", function () {
        $('.tourForm').css('display', 'none');
        $('.hotelForm').css('display', 'flex');
        $('.selectedType').css('right', '2.5%')
    });

    $(document).on("click", "#TOUR", function () {
        $('.hotelForm').css('display', 'none');
        $('.tourForm').css('display', 'flex');
        $('.selectedType').css('right', '11.5%')
    });

    $(document).on("click", "#mabda", function () {
        $('.mabdaCont').toggleClass('active');
        $('.maghsadCont').removeClass('active');
    });

    $(document).on("click", "#maghsad", function () {
        $('.maghsadCont').toggleClass('active');
        $('.mabdaCont').removeClass('active');
    });

    $(document).on("click", ".singleMabda", function () {
        let ftxt = $(this).text();
        $('.mabdaCont').toggleClass('active');
        $('.mabdaMAin').text(ftxt)
    });

    $(document).on("click", ".singleMaghsad", function () {
        let ftxt = $(this).text();
        $('.maghsadCont').toggleClass('active');
        $('.maghsadMAin').text(ftxt)
    });

    $(document).on("click", ".mobNavBtn", function () {
        $('.mobNav').toggleClass('active');
    });




    $(".hotelSlider").each(function () {
        const slider = $(this);
        const track = slider.find(".sliderTrack");

        function getStep() {
            const cards = track.find(".mashhadHotelsSingle");
            if (cards.length < 2) return cards.first().outerWidth();

            // ✅ Real step = distance between 1st and 2nd card (includes gap)
            return cards.eq(1).position().left - cards.eq(0).position().left;
        }

        slider.find(".sliderNext").on("click", function () {
            let step = getStep();
            track.stop().animate({ scrollLeft: track.scrollLeft() + step }, 400);
        });

        slider.find(".sliderPrev").on("click", function () {
            let step = getStep();
            track.stop().animate({ scrollLeft: track.scrollLeft() - step }, 400);
        });

        // Optional: on resize keep things clean
        $(window).on("resize", function () {
            track.scrollLeft(0);
        });
    });

});

$(document).ready(function () {
    const $img = $(".navDropMenuimg");
    const defaultSrc = $img.attr("src");
    $(".navDropMenu a").hover(
        function () {
            const newSrc = $(this).data("img");
            if (newSrc) $img.attr("src", newSrc);
        },
        function () {
            $img.attr("src", defaultSrc);
        }
    );
});
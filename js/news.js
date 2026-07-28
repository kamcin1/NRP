
$(document).ready(function() {
    $('.filter-btn').on('click', function() {
        $('.filter-btn').removeClass('active');
        $(this).addClass('active');
        
        const filter = $(this).data('filter');
        
        if (filter === 'all') {
            $('.card').fadeIn(500);
        } else {
            $('.card').each(function() {
                if ($(this).data('category') === filter) {
                    $(this).fadeIn(500);
                } else {
                    $(this).fadeOut(300);
                }
            });
        }
    });
});

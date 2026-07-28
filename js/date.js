$(document).ready(function() {

    const months = [
      "فروردین", "اردیبهشت", "خرداد", "تیر", "مرداد", "شهریور",
      "مهر", "آبان", "آذر", "دی", "بهمن", "اسفند"
    ];
    const gDate = new Date();
    const jDate = jalaali.toJalaali(gDate);
    const day = jDate.jd;
    const monthName = months[jDate.jm - 1];
    const year = jDate.jy;
    const formattedDate = `${day} ${monthName} ${year}`;
    $('.sDate').text(formattedDate);

    const gn1Date = new Date();
    gn1Date.setDate(gDate.getDate() + 1);
    const jn1Date = jalaali.toJalaali(gn1Date);
    const n1day = jn1Date.jd;
    const n1monthName = months[jn1Date.jm - 1];
    const n1year = jn1Date.jy;
    const n1formattedDate = `${n1day} ${n1monthName} ${n1year}`;
    $('.fDate').text(n1formattedDate);

    let nextYear = year;
    let nextMounth =  jDate.jm + 1;
    if(nextMounth > 12){
        nextMounth = 1;
        nextYear += 1;
    }

    $('.SDTYear').text(year);
    $('.SDTYearE').text(nextYear);
    $('.SDTMonth').text(monthName);
    $('.SDTMonthE').text(months[nextMounth - 1]);

    const monthFirstDay = jalaali.toGregorian(year , jDate.jm , 1);
    const firstDate = new Date(monthFirstDay.gy, monthFirstDay.gm-1 , monthFirstDay.gd)
    const startDay = (firstDate.getDay() + 1) % 7;

    const monthLen = jalaali.jalaaliMonthLength(year , jDate.jm);
    
    let tbody = $('.cal1Body');
    tbody.empty();

    let row = $('<tr></tr>');

    for(let i = 0; i<startDay ; i++){
        row.append('<td></td>');
    }

    for(let i = startDay; i<monthLen+startDay; i++){
        let t = i%7;

        let td = $('<td></td>');
        let div = $(`<div class="SDTday" data-month="${monthName}" data-year="${year}"> </div>`);
        let sp = $('<span></span>').text(i-startDay+1)
        div.append(sp)
        td.append(div)

        if((i-startDay+1) < day){
            div.addClass('disable');
        }

        if(t==6){
            div.addClass('holiday');
        }

        if((i-startDay+1) == day){
            div.addClass('today');
        }

        row.append(td);

        if(t == 6){
            tbody.append(row);
            row = $('<tr></tr>');
        }

    }

    if(row.children().length > 0){
        while(row.children().length < 7){
            row.append('<td></td>');
        }
        tbody.append(row);
    }

    const nmonthFirstDay = jalaali.toGregorian(nextMounth , nextMounth , 1);
    const nfirstDate = new Date(nmonthFirstDay.gy, nmonthFirstDay.gm-1 , nmonthFirstDay.gd)
    const nstartDay = (nfirstDate.getDay() + 1) % 7;

    const nmonthLen = jalaali.jalaaliMonthLength(n1year , nextMounth);
    
    let ntbody = $('.cal2Body');
    ntbody.empty();

    let nrow = $('<tr></tr>');

    for(let i = 0; i<nstartDay ; i++){
        nrow.append('<td></td>');
    }

    for(let i = nstartDay; i<nmonthLen+nstartDay; i++){
        let t = i%7;

        let td = $('<td></td>');
        let div = $(`<div class="SDTday" data-month="${months[nextMounth - 1]}" data-year="${n1year}"> </div>`);
        let sp = $('<span></span>').text(i-nstartDay+1)
        div.append(sp)
        td.append(div)

        if(t==6){
            div.addClass('holiday');
        }

        nrow.append(td);

        if(t == 6){
            ntbody.append(nrow);
            nrow = $('<tr></tr>');
        }

    }

    if(nrow.children().length > 0){
        while(nrow.children().length < 7){
            nrow.append('<td></td>');
        }
        ntbody.append(nrow);
    }

    function updateNDPM() {
        $('.numDayPickerMain').empty();

        const startDateText = $('.sDate').text().trim();
        const dateParts = startDateText.split(' ');
        const strDay = parseInt(dateParts[0]);
        const strMonthName = dateParts[1];
        const strYear = parseInt(dateParts[2]);
        
        const strMonthIndex = months.findIndex(month => month === strMonthName) + 1;

        const strJalaliDate = {
            jy: strYear,
            jm: strMonthIndex,
            jd: strDay
        };
        const strGregorianDate = jalaali.toGregorian(strJalaliDate.jy, strJalaliDate.jm, strJalaliDate.jd);

        const startDate = new Date(strGregorianDate.gy, strGregorianDate.gm - 1, strGregorianDate.gd);

        const nod = parseInt($('.nextDayCount').text());
        const tn1Date = new Date(startDate);
        tn1Date.setDate(tn1Date.getDate() + nod);
        const jtn1Date = jalaali.toJalaali(tn1Date);
        const tn1day = jtn1Date.jd;
        const tn1monthName = months[jtn1Date.jm - 1];
        const tn1year = jtn1Date.jy;
        const tn1formattedDate = `${tn1day} ${tn1monthName} ${tn1year}`;
        $('.fDate').text(tn1formattedDate);

        for(let i = 1; i<=10; i++){
            const tDate = new Date(startDate);
            tDate.setDate(tDate.getDate() + i);
            const jtDate = jalaali.toJalaali(tDate);
            const tday = jtDate.jd;
            const tmonthName = months[jtDate.jm - 1];
            const tyear = jtDate.jy;
            const tformattedDate = `${tday} ${tmonthName} ${tyear}`;
            let daydiv = `<div class="NDPsingleDay">
                                <div class="NDPHead">
                                    <span class="NDPTitle">${i}</span>
                                    <span style="margin-top: 7px;">شب</span>
                                </div>
                                <span class="NDPDate">${tformattedDate}</span>
                            </div>`;
            $('.numDayPickerMain').append(daydiv);
        }
    }

    updateNDPM();

    $(document).on("click", "#EnterDate , #EnterDate2", function () {
        $('body').css('overflow','hidden')
        $('.datePickerCont').css('display','block');
        setTimeout(() => {
            $('.datePickerCont').css('right','50%');
        }, 25);
    });

    $(document).on("click", ".DPCclose", function () {
        $('.datePickerCont').css('display','none');
        $('.shade').css('display','none');
        $('body').css('overflow','')
        setTimeout(() => {
            $('.datePickerCont').css('right','-100%');
            $('.shade').css('opacity','0');
        }, 500);
    });

    $(document).on("click", "#ExitDate , #ExitDate2", function () {
        $('body').css('overflow','hidden')
        $('.numDayPicker').css('display','block');
        setTimeout(() => {
            $('.numDayPicker').css('right','50%');
        }, 25);
    });

    $(document).on("click", ".SDTday", function () {
        let picked = "";
        const daypicked = $(this).find('span').text();
        pickmon = $(this).data('month');
        pickyea = $(this).data('year');
        picked += daypicked;
        picked += " ";
        picked += pickmon;
        picked += " ";
        picked += pickyea;
        $('.sDate').text(picked);
        $('.datePickerCont').css('display','none');
        $('.shade').css('display','none');
        $('body').css('overflow','')
        setTimeout(() => {
            $('.datePickerCont').css('right','-100%');
            $('.shade').css('opacity','0');
        }, 500);
        updateNDPM();
    });

    $(document).on("click", "#dateP", function () {
        $('body').css('overflow','hidden')
        $('.datePickerCont').css('display','block');
        $('.shade').css('display','block');
        setTimeout(() => {
            $('.datePickerCont').css('right','50%');
            $('.shade').css('opacity','1');
        }, 25);
    });

    $(document).on("click", "#afP", function () {
        $('body').css('overflow','hidden')
        $('.numafrad').css('display','block');
        $('.shade').css('display','block');
        setTimeout(() => {
            $('.numafrad').css('right','50%');
            $('.shade').css('opacity','1');
        }, 25);
    });

    $(document).on("click", ".numAfSub", function () {
        $('.numafrad').css('display','none');
        $('.shade').css('display','none');
        $('body').css('overflow','')
        setTimeout(() => {
            $('.numafrad').css('right','-100%');
            $('.shade').css('opacity','0');
        }, 500);
    });

    $(document).on("click", ".NDPclose", function () {
        $('.numDayPicker').css('display','none');
        $('.shade').css('display','none');
        $('body').css('overflow','')
        setTimeout(() => {
            $('.numDayPicker').css('right','-100%');
            $('.shade').css('opacity','0');
        }, 500);
    });

    $(document).on("click", ".SNAFBadultup", function () {
        let adval = parseInt($('.SNAFNadult').eq(0).text());
        if(adval < 10){
            $('.SNAFNadult').text(adval + 1)
        }
        let adval2 = parseInt($('.SNAFNadult2').eq(0).text());
        if(adval2 < 10){
            $('.SNAFNadult2').text(adval2 + 1)
        }
    });

    $(document).on("click", ".SNAFBadultdown", function () {
        let adval = parseInt($('.SNAFNadult').eq(0).text());
        if(adval > 1){
            $('.SNAFNadult').text(adval - 1)
        }
        let adval2 = parseInt($('.SNAFNadult2').eq(0).text());
        if(adval2 > 1){
            $('.SNAFNadult2').text(adval2 - 1)
        }
    });

    $(document).on("click", ".SNAFBchildup", function () {
        let adval = parseInt($('.SNAFNchild').eq(0).text());
        if(adval < 10){
            $('.SNAFNchild').text(adval + 1)
        }
        let adval2 = parseInt($('.SNAFNchild2').eq(0).text());
        if(adval2 < 10){
            $('.SNAFNchild2').text(adval2 + 1)
        }
    });

    $(document).on("click", ".SNAFBchilddown", function () {
        let adval = parseInt($('.SNAFNchild').eq(0).text());
        if(adval > 0){
            $('.SNAFNchild').text(adval - 1)
        }
        let adval2 = parseInt($('.SNAFNchild2').eq(0).text());
        if(adval2 > 0){
            $('.SNAFNchild2').text(adval2 - 1)
        }
    });

    $(document).on("click", ".SNAFBbabyup", function () {
        let adval = parseInt($('.SNAFNbaby').eq(0).text());
        if(adval < 10){
            $('.SNAFNbaby').text(adval + 1)
        }
        let adval2 = parseInt($('.SNAFNbaby2').eq(0).text());
        if(adval2 < 10){
            $('.SNAFNbaby2').text(adval2 + 1)
        }
    });

    $(document).on("click", ".SNAFBbabydown", function () {
        let adval = parseInt($('.SNAFNbaby').eq(0).text());
        if(adval > 0){
            $('.SNAFNbaby').text(adval - 1)
        }
        let adval2 = parseInt($('.SNAFNbaby2').eq(0).text());
        if(adval2 > 0){
            $('.SNAFNbaby2').text(adval2 - 1)
        }
    });

    $(document).on('click', '.NDPsingleDay', function() {
        const dayCount = $(this).find('.NDPTitle').text();
        const dateText = $(this).find('.NDPDate').text();
        
        $('.nextDayCount').text(dayCount);
        $('.fDate').text(dateText);

        $('.numDayPicker').css('display','none');
        $('body').css('overflow','')
        setTimeout(() => {
            $('.numDayPicker').css('right','-100%');
        }, 500);
    });

});
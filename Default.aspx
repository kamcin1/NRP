<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html lang="fa" dir="rtl">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>نیگن رز پاژ</title>
    <link rel="stylesheet" href="./fa/css/all.css" />
    <link rel="stylesheet" href="./style/app.css" />
    <link rel="stylesheet" href="./style/login.css" />
</head>

<body>
    <svg style="display: none">
        <filter
            id="glass-distortion"
            x="0%"
            y="0%"
            width="100%"
            height="100%"
            filterUnits="objectBoundingBox">
            <feTurbulence
                type="fractalNoise"
                baseFrequency="0.01 0.01"
                numOctaves="1"
                seed="5"
                result="turbulence" />
            <!-- Seeds: 14, 17,  -->

            <feComponentTransfer in="turbulence" result="mapped">
                <feFuncR type="gamma" amplitude="1" exponent="10" offset="0.5" />
                <feFuncG type="gamma" amplitude="0" exponent="1" offset="0" />
                <feFuncB type="gamma" amplitude="0" exponent="1" offset="0.5" />
            </feComponentTransfer>

            <feGaussianBlur in="turbulence" stdDeviation="3" result="softMap" />

            <feSpecularLighting
                in="softMap"
                surfaceScale="5"
                specularConstant="1"
                specularExponent="100"
                lighting-color="white"
                result="specLight">
                <fePointLight x="-200" y="-200" z="300" />
            </feSpecularLighting>

            <feComposite
                in="specLight"
                operator="arithmetic"
                k1="0"
                k2="1"
                k3="1"
                k4="0"
                result="litImage" />

            <feDisplacementMap
                in="SourceGraphic"
                in2="softMap"
                scale="60"
                xChannelSelector="R"
                yChannelSelector="G" />
        </filter>
    </svg>
    <nav class="navbar">
        <div class="navMenu">
            <img class="logoImg" src="./images/logo2.png" alt="" />
            <a href="/">خانه</a>
            <div class="navDrop">
                <a class="navDropBtn" href="./hotel.aspx">هتل ها
            <i class="fa fa-chevron-down"></i>
                </a>

                <div class="navDropMenu">
                    <img class="navDropMenuimg" src="./images/dropImg.jpg" alt="" />
                    <div class="navDropMenuCols">
                        <div
                            class="navDropMenuCol"
                            style="border-left: 1px solid #c9c9c9"
                            id="CityCol1">
                        </div>
                        <div
                            class="navDropMenuCol"
                            style="padding-right: 15px"
                            id="CityCol2">
                        </div>
                    </div>
                </div>
            </div>
            <div class="navDrop">
                <a class="navDropBtn" href="./tour.aspx">تور ها
            <i class="fa fa-chevron-down"></i>
                </a>

                <div class="navDropMenu">
                    <img class="navDropMenuimg" src="./images/dropImg.jpg" alt="" />
                    <div class="navDropMenuCols">
                        <div
                            class="navDropMenuCol"
                            style="border-left: 1px solid #c9c9c9">
                            <a href="#" data-img="./images/tehran.jpg">تهران</a>
                            <a href="#" data-img="./images/mashhad.jpg">مشهد</a>
                            <a href="#" data-img="">کیش</a>
                            <a href="#" data-img="">قشم</a>
                            <a href="#" data-img="">اصفهان</a>
                        </div>
                        <div class="navDropMenuCol" style="padding-right: 15px">
                            <a href="#" data-img="">یزد</a>
                            <a href="#" data-img="">کرمان</a>
                            <a href="#" data-img="">ساری</a>
                            <a href="#" data-img="">تبریز</a>
                            <a href="#" data-img="">سایر شهر ها</a>
                        </div>
                    </div>
                </div>
            </div>
            <a href="./flight.aspx">پرواز</a>
            <a href="./AboutUs.aspx">درباره ما</a>
            <a href="./ContactUs.aspx">ارتباط با ما</a>
        </div>
        <button class="mobNavBtn"><i class="fa fa-bars"></i></button>
        <img class="logoImg2" src="./images/logo2.png" alt="" />
        <div class="loginBTN">ورود / ثبت نام</div>
    </nav>
    <div class="mobNav">
        <a href="/">خانه</a>
        <a href="./hotel.aspx">هتل ها</a>
        <a href="./tour.aspx">تور ها</a>
        <a href="./AboutUs.aspx">درباره ما</a>
        <a href="./ContactUs.aspx">ارتباط با ما</a>
    </div>
    <div class="datePickerCont">
        <div class="DPCtop">
            <i class="fa fa-calendar"></i>
            <span>تاریخ ورود به هتل</span>
            <button class="DPCclose"><i class="fa fa-window-close"></i></button>
        </div>
        <div class="datePickers">
            <div class="singleDate">
                <div class="SDTitle">
                    <span class="SDTMonth"></span>
                    <span class="SDTYear"></span>
                </div>
                <table class="calendar">
                    <thead>
                        <tr>
                            <th>شنبه</th>
                            <th>یکشنبه</th>
                            <th>دوشنبه</th>
                            <th>سه‌شنبه</th>
                            <th>چهارشنبه</th>
                            <th>پنج‌شنبه</th>
                            <th>جمعه</th>
                        </tr>
                    </thead>
                    <tbody class="cal1Body"></tbody>
                </table>
            </div>
            <div class="singleDate noMob">
                <div class="SDTitle">
                    <span class="SDTMonthE montht"></span>
                    <span class="SDTYearE yeart"></span>
                </div>
                <table class="calendar">
                    <thead>
                        <tr>
                            <th>شنبه</th>
                            <th>یکشنبه</th>
                            <th>دوشنبه</th>
                            <th>سه‌شنبه</th>
                            <th>چهارشنبه</th>
                            <th>پنج‌شنبه</th>
                            <th>جمعه</th>
                        </tr>
                    </thead>
                    <tbody class="cal2Body"></tbody>
                </table>
            </div>
        </div>
    </div>
    <div class="numDayPicker">
        <div class="DPCtop">
            <i class="fa fa-calendar"></i>
            <span>تعداد شب های اقامت</span>
            <button class="NDPclose"><i class="fa fa-window-close"></i></button>
        </div>
        <div class="numDayPickerMain"></div>
    </div>
    <div class="numafrad">
        <div class="pickNumAf">
            <div class="singleNumAf">
                <img class="SNAFImg" src="./images/adult.png" alt="" />
                <span class="SNAFTitle">بزرگسال</span>
                <span class="SNAFNum SNAFNadult">1</span>
                <div class="SNAFBtn">
                    <button class="SNAFBadultup">
                        <i class="fa fa-chevron-up"></i>
                    </button>
                    <button class="SNAFBadultdown">
                        <i class="fa fa-chevron-down"></i>
                    </button>
                </div>
            </div>
            <div class="singleNumAf">
                <img class="SNAFImg" src="./images/child.png" alt="" />
                <span class="SNAFTitle">کودک <span>(بین 2 تا 12 سال)</span></span>
                <span class="SNAFNum SNAFNchild">0</span>
                <div class="SNAFBtn">
                    <button class="SNAFBchildup">
                        <i class="fa fa-chevron-up"></i>
                    </button>
                    <button class="SNAFBchilddown">
                        <i class="fa fa-chevron-down"></i>
                    </button>
                </div>
            </div>
            <div class="singleNumAf">
                <img class="SNAFImg" src="./images/baby.png" alt="" />
                <span class="SNAFTitle">خردسال <span>(کمتر از 2 سال)</span></span>
                <span class="SNAFNum SNAFNbaby">0</span>
                <div class="SNAFBtn">
                    <button class="SNAFBbabyup">
                        <i class="fa fa-chevron-up"></i>
                    </button>
                    <button class="SNAFBbabydown">
                        <i class="fa fa-chevron-down"></i>
                    </button>
                </div>
            </div>
        </div>
        <button class="numAfSub">تایید و ادامه</button>
    </div>
    <div class="darkGrad" id="authOverlay" aria-hidden="true">
        <div
            class="modalLogin"
            id="authCard"
            role="dialog"
            aria-modal="true"
            aria-labelledby="authTitleLive">
            <button class="auth-close" type="button" aria-label="بستن">×</button>

            <div class="loginCont">
                <!-- Media / brand panel — desktop only, unchanged photo/theme -->
                <div class="loginPanel loginMedia">
                    <div class="loginMedia-inner loginMedia-inner-left">
                        <h1 class="loginMedia-title">خوش آمدید</h1>
                        <p class="loginMedia-subtitle">
                            برای ادامه، وارد حساب کاربری خود شوید
                        </p>
                    </div>
                </div>

                <!-- Form panel — full width on mobile -->
                <div class="loginPanel loginMainForm">
                    <div class="loginMainForm-inner">
                        <div class="step-dots" id="stepDots">
                            <span class="step-dot is-active" data-step-dot="0"></span>
                            <span class="step-dot" data-step-dot="1"></span>
                            <span class="step-dot" data-step-dot="2"></span>
                        </div>

                        <div class="step-viewport">
                            <div class="step-track" id="stepTrack" dir="ltr">
                                <!-- ============ STEP 1 — phone number ============ -->
                                <section
                                    class="step-slide is-active"
                                    data-step="phone"
                                    dir="rtl">
                                    <h1 class="auth-title" id="authTitleLive">ورود به حساب</h1>
                                    <p class="auth-desc">شماره موبایل خود را وارد کنید</p>

                                    <form class="auth-form" id="phoneForm" novalidate>
                                        <div class="field">
                                            <label for="phoneInput">شماره موبایل</label>
                                            <input
                                                type="text"
                                                id="phoneInput"
                                                inputmode="numeric"
                                                placeholder="09150000000"
                                                autocomplete="tel"
                                                required />
                                            <span
                                                class="field-error"
                                                data-error-for="phoneInput"></span>
                                        </div>

                                        <button
                                            type="submit"
                                            class="primary-btn"
                                            id="phoneSubmitBtn">
                                            <span class="btn-label">دریافت کد تایید</span>
                                            <span class="btn-spinner" aria-hidden="true"></span>
                                        </button>
                                    </form>
                                </section>

                                <!-- ============ STEP 2 — OTP ============ -->
                                <section class="step-slide" data-step="otp" dir="rtl">
                                    <button
                                        type="button"
                                        class="step-back"
                                        data-back="phone"
                                        aria-label="بازگشت">
                                        <i class="fa fa-arrow-right"></i>
                                    </button>

                                    <h1 class="auth-title">کد تایید</h1>
                                    <p class="auth-desc">
                                        کد ارسال شده به شماره
                      <span class="phone-echo" id="otpPhoneEcho">-</span> را
                      وارد کنید
                                    </p>

                                    <form class="auth-form" id="otpForm" novalidate>
                                        <div class="field otp-field">
                                            <label for="otpInput">کد تایید</label>
                                            <input
                                                type="text"
                                                id="otpInput"
                                                inputmode="numeric"
                                                maxlength="5"
                                                placeholder="• • • • •"
                                                autocomplete="one-time-code"
                                                required />
                                            <span
                                                class="field-error"
                                                data-error-for="otpInput"></span>
                                        </div>

                                        <div class="otp-resend">
                                            <span class="otp-resend-text">کدی دریافت نکردید؟</span>
                                            <button
                                                type="button"
                                                class="linkish resend-btn"
                                                id="resendOtpBtn"
                                                disabled>
                                                ارسال مجدد <span id="resendTimer">(۰۱:۳۰)</span>
                                            </button>
                                        </div>

                                        <button
                                            type="submit"
                                            class="primary-btn"
                                            id="otpSubmitBtn">
                                            <span class="btn-label">تایید و ورود</span>
                                            <span class="btn-spinner" aria-hidden="true"></span>
                                        </button>
                                    </form>
                                </section>

                                <!-- ============ STEP 3 — complete registration ============ -->
                                <section class="step-slide" data-step="register" dir="rtl">
                                    <button
                                        type="button"
                                        class="step-back"
                                        data-back="phone"
                                        aria-label="بازگشت">
                                        <i class="fa fa-arrow-right"></i>
                                    </button>

                                    <h1 class="auth-title">تکمیل ثبت‌نام</h1>
                                    <p class="auth-desc">
                                        برای اولین‌بار وارد شده‌اید، لطفاً اطلاعات خود را کامل
                      کنید
                                    </p>

                                    <form class="auth-form" id="registerForm" novalidate>
                                        <div class="field">
                                            <label for="regFullname">نام و نام خانوادگی</label>
                                            <input
                                                type="text"
                                                id="regFullname"
                                                placeholder="نام و نام خانوادگی"
                                                autocomplete="name"
                                                required />
                                            <span
                                                class="field-error"
                                                data-error-for="regFullname"></span>
                                        </div>

                                        <div class="field">
                                            <label for="regEmail">ایمیل</label>
                                            <input
                                                type="email"
                                                id="regEmail"
                                                placeholder="example@email.com"
                                                autocomplete="email"
                                                required />
                                            <span
                                                class="field-error"
                                                data-error-for="regEmail"></span>
                                        </div>

                                        <div class="field">
                                            <label for="regPhone">شماره موبایل</label>
                                            <input
                                                type="text"
                                                id="regPhone"
                                                readonly
                                                tabindex="-1" />
                                        </div>

                                        <button
                                            type="submit"
                                            class="primary-btn"
                                            id="registerSubmitBtn">
                                            <span class="btn-label">تکمیل ثبت‌نام</span>
                                            <span class="btn-spinner" aria-hidden="true"></span>
                                        </button>
                                    </form>
                                </section>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="topSlider">
        <div class="bgImages">
            <img class="bgiSingle" src="./images/Bandar-Abbas-B.jpg" alt="" />
        </div>
        <div class="chooseTop">
            <div class="chooseTopType">
                <div class="selectedType"></div>
                <div id="HOTEL" class="chooseType">
                    <img src="./images/hotel.png" alt="" />
                    <span>هتل</span>
                </div>
                <div id="TOUR" class="chooseType">
                    <img src="./images/tour.png" alt="" />
                    <span>تور</span>
                </div>
            </div>
            <div class="chooseTopForm">
                <div class="datePickCont hotelForm">
                    <span class="datePickContHead">تاریخ ورود</span>
                    <div id="EnterDate" class="ctfSingle2">
                        <span class="sDate"></span>
                    </div>
                </div>
                <div class="datePickCont hotelForm">
                    <span class="datePickContHead">به مدت</span>
                    <div id="ExitDate" class="ctfSingle2">
                        <span class="fDatecont"><span class="nextDayCount">1</span> شب (
                <span class="fDate"></span>)</span>
                    </div>
                </div>
                <div class="datePickCont hotelForm">
                    <span class="dateInpHead">تعداد افراد</span>
                    <div id="afP" class="ctfSingle2">
                        <span><span class="SNAFNadult">1</span>بزرگسال ،
                <span class="SNAFNchild">0</span> کودک ،
                <span class="SNAFNbaby">0</span> خردسال</span>
                    </div>
                </div>
                <button class="ctfSingle ctfBtn hotelForm">جست و جو</button>
                <div class="datePickCont small tourForm">
                    <span class="datePickContHead">مبدا</span>
                    <div id="mabda" class="ctfSingle2">
                        <span class="mabdaMAin">مشهد</span>
                    </div>
                    <div class="mabdaCont">
                        <div class="singleMabda">
                            <span>مشهد</span>
                        </div>
                        <div class="singleMabda">
                            <span>تهران</span>
                        </div>
                        <div class="singleMabda">
                            <span>اصفهان</span>
                        </div>
                        <div class="singleMabda">
                            <span>یزد</span>
                        </div>
                        <div class="singleMabda">
                            <span>اهواز</span>
                        </div>
                        <div class="singleMabda">
                            <span>اهواز</span>
                        </div>
                    </div>
                </div>
                <div class="datePickCont small tourForm">
                    <span class="datePickContHead">مقصد</span>
                    <div id="maghsad" class="ctfSingle2">
                        <span class="maghsadMAin">قشم</span>
                    </div>
                    <div class="maghsadCont">
                        <div class="singleMaghsad">
                            <span>مشهد</span>
                        </div>
                        <div class="singleMaghsad">
                            <span>تهران</span>
                        </div>
                        <div class="singleMaghsad">
                            <span>اصفهان</span>
                        </div>
                        <div class="singleMaghsad">
                            <span>یزد</span>
                        </div>
                        <div class="singleMaghsad">
                            <span>اهواز</span>
                        </div>
                        <div class="singleMaghsad">
                            <span>اهواز</span>
                        </div>
                    </div>
                </div>
                <div class="datePickCont tourForm">
                    <span class="datePickContHead">تاریخ حر کت</span>
                    <div id="EnterDate2" class="ctfSingle2">
                        <span class="sDate2"></span>
                    </div>
                </div>
                <div class="datePickCont tourForm">
                    <span class="datePickContHead">به مدت</span>
                    <div id="ExitDate2" class="ctfSingle2">
                        <span class="fDatecont2"><span class="nextDayCount2">1</span> روز (
                <span class="fDate2"></span>)</span>
                    </div>
                </div>
                <div class="datePickCont tourForm">
                    <span class="dateInpHead">تعداد افراد</span>
                    <div id="afP2" class="ctfSingle2">
                        <span><span class="SNAFNadult2">1</span>بزرگسال ،
                <span class="SNAFNchild2">0</span> کودک ،
                <span class="SNAFNbaby2">0</span> خردسال</span>
                    </div>
                </div>
                <button class="ctfSingle ctfBtn tourForm">جست و جو</button>
            </div>
        </div>
    </div>
    <div class="topMobSlider">
        <div class="topMobButtons">
            <button
                class="topMobButtonS"
                onclick="window.location.href='Hotel.aspx'">
                <img src="./images/hotel2.png" alt="" />
                <a href="Hotel.aspx">هتل ها</a>
            </button>
            <button
                class="topMobButtonS"
                onclick="window.location.href='Tour.aspx'">
                <img src="./images/tour2.png" alt="" />
                <a href="Tour.aspx">تور ها</a>
            </button>
            <button
                class="topMobButtonS"
                onclick="window.location.href='flight.aspx'">
                <img src="./images/flight2.png" alt="" />
                <a href="flight.aspx">پرواز ها</a>
            </button>
        </div>
    </div>
    <div class="mainContaner">
        <div class="singleCityHotel">
            <div class="hotelTitleSec">
                <span class="hotelsTitle">هتل های مشهد</span>
                <a href="#">مشاهده همه</a>
            </div>
            <div class="hotelSlider">
                <button class="sliderBtn sliderPrev">
                    <i class="fa fa-chevron-right"></i>
                </button>
                <div class="mashhadHotels sliderTrack" id="mashhadHotelsList"></div>
                <button class="sliderBtn sliderNext">
                    <i class="fa fa-chevron-left"></i>
                </button>
            </div>
        </div>
        <div class="singleCityHotel">
            <div class="hotelTitleSec">
                <span class="hotelsTitle">هتل های کیش</span>
                <a href="#">مشاهده همه</a>
            </div>
            <div class="hotelSlider">
                <button class="sliderBtn sliderPrev">
                    <i class="fa fa-chevron-right"></i>
                </button>
                <div class="mashhadHotels sliderTrack" id="KishHotelsList"></div>
                <button class="sliderBtn sliderNext">
                    <i class="fa fa-chevron-left"></i>
                </button>
            </div>
        </div>

        <div class="singleCityHotel">
            <div class="hotelTitleSec">
                <span class="hotelsTitle">تور های محبوب</span>
                <a href="#">مشاهده همه</a>
            </div>
            <div class="hotelSlider">
                <button class="sliderBtn sliderPrev">
                    <i class="fa fa-chevron-right"></i>
                </button>
                <div class="mashhadHotels sliderTrack" id="Tour_List"></div>
                <button class="sliderBtn sliderNext">
                    <i class="fa fa-chevron-left"></i>
                </button>
            </div>
        </div>
    </div>
    <div class="aboutContaner">
        <div class="aboutTxt">
            <span class="aboutTitle">درباره نگین رز پاژ</span>
            <span class="aboutSub">شرکت نگین رز پاژ با هدف ارائه خدمات حرفه‌ای و مطمئن در حوزه گردشگری
          فعالیت می‌کند و تمرکز اصلی آن بر رزرو هتل و برگزاری تورهای مسافرتی
          داخلی و خارجی است. این شرکت با تکیه بر تیمی مجرب، همکاری با
          تأمین‌کنندگان معتبر و رویکردی مشتری‌محور، تلاش می‌کند تجربه‌ای آسان،
          مقرون‌به‌صرفه و باکیفیت از سفر را برای مسافران فراهم آورد و رضایت
          حداکثری آنان را در تمامی مراحل برنامه‌ریزی و اجرای سفر تضمین
          کند.</span>
        </div>
        <img class="aboutImg" src="./images/about.jpg" alt="" />
    </div>
    <div class="whyNegin">
        <span class="whyTitle">چرا نگین رز پاژ</span>
        <span class="whySub">دلیل برتری نگین رز پاژ نسبت به رقبا و خدمات برتر ما</span>
        <div class="whyUsMain">
            <img src="./images/why1.jpg" alt="" />
            <img src="./images/why2.jpg" alt="" />
            <img src="./images/why3.jpg" alt="" />
        </div>
    </div>
    <div class="citiesCont">
        <div class="citiTxt">
            <span class="citiesContTitle"><span class="citiname">شیراز</span> ، شهر بهار نارنج</span>
            <button class="seeTour">مشاهده تور ها</button>
        </div>
        <div class="citiImagCont">
            <div class="citiImgSingle1">
                <img class="citiSingleMain" src="./images/shiraz.jpg" alt="" />
                <span class="ciriSingleTxt">آرامگاه سعدی شیرازی</span>
            </div>
            <div class="citiImgSingle2">
                <img class="citiSingleMain" src="./images/shiraz1.jpg" alt="" />
                <span class="ciriSingleTxt">دروازه قرآن</span>
            </div>
            <div class="citiImgSingle3">
                <img class="citiSingleMain" src="./images/shiraz4.jpg" alt="" />
                <span class="ciriSingleTxt">باغ ارم</span>
            </div>
            <div class="citiImgSingle7">
                <img class="citiSingleMain" src="./images/shiraz2.jpg" alt="" />
                <span class="ciriSingleTxt">آرامگاه حافظ شیرازی</span>
            </div>
        </div>
    </div>
    <div class="citiesCont">
        <div class="citiTxt">
            <span class="citiesContTitle"><span class="citiname">چابهار</span> ، سرزمین همیشه بهار
            </span>
            <button class="seeTour">مشاهده تور ها</button>
        </div>
        <div class="citiImagCont">
            <div class="citiImgSingle1">
                <img class="citiSingleMain" src="./images/chab4.jpg" alt="" />
                <span class="ciriSingleTxt">کوه های مریخی</span>
            </div>
            <div class="citiImgSingle2">
                <img class="citiSingleMain" src="./images/chab3.jpg" alt="" />
                <span class="ciriSingleTxt">ساحل مکران</span>
            </div>
            <div class="citiImgSingle3">
                <img class="citiSingleMain" src="./images/chab2.jpg" alt="" />
                <span class="ciriSingleTxt">اسکله بریس</span>
            </div>
            <div class="citiImgSingle7">
                <img class="citiSingleMain" src="./images/chab.jpg" alt="" />
                <span class="ciriSingleTxt">تالاب لیپار</span>
            </div>
        </div>
    </div>
    <footer class="footer">
        <div class="footerInner">
            <div class="footerCol footerBrand">
                <div class="footerLogo">
                    <img src="./images/logo.png" alt="Logo" />
                </div>

                <span class="footerTitle">NeginRosePazh.ir</span>

                <p class="footerDesc">
                    رزرو آنلاین هتل و تورهای داخلی و خارجی با بهترین قیمت، ضمانت کیفیت و
            پشتیبانی ۲۴ ساعته.
                </p>

                <%--
          <div class="footerTrust">
            <span>✔ بهترین قیمت</span>
            <span>✔ پشتیبانی سریع</span>
            <span>✔ پرداخت امن</span>
          </div>
                --%>
            </div>

            <div class="footerCol footerLinks">
                <h4>لینک‌های سریع</h4>
                <a href="/">خانه</a>
                <a href="./hotels.html">هتل ها</a>
                <a href="./tours.html">تور ها</a>
                <a href="#">درباره ما</a>
                <a href="#">ارتباط با ما</a>
            </div>

            <div class="footerCol footerLinks">
                <h4>شهرهای محبوب</h4>
                <a href="#">تور مشهد</a>
                <a href="#">تور کیش</a>
                <a href="#">تور استانبول</a>
                <a href="#">تور آنتالیا</a>
                <a href="#">تور دبی</a>
            </div>

            <div class="footerCol footerContact">
                <h4>اطلاعات تماس</h4>

                <div class="contactRow">
                    <i class="fa fa-phone"></i>
                    <span>051-33011-4505</span>
                </div>

                <div class="contactRow">
                    <i class="fa fa-envelope"></i>
                    <span>NRP724.co@gmail.com</span>
                </div>

                <div class="contactRow">
                    <i class="fa fa-map"></i>
                    <span>مشهد، میدان راه آهن- ابتدای خیابان هاشمی نژاد - جنب هتل صدف</span>
                </div>

                <div class="footerSocials">
                    <a class="footerSocialssingle" href="#">
                        <img src="./images/eitaLogo.png" alt="Eita" />
                    </a>
                    <a class="footerSocialssingle" href="#">
                        <img src="./images/instaLogo.png" alt="Instagram" />
                    </a>
                    <a class="footerSocialssingle" href="#">
                        <img src="./images/whatsAppLogo.png" alt="Whatsapp" />
                    </a>
                </div>
            </div>
        </div>
    </footer>

    <script src="./js/jquery.js"></script>
    <script src="./js/jalili.js"></script>
    <script src="./js/date.js"></script>
    <script src="./js/date2.js"></script>
    <script src="./js/main.js"></script>
    <script src="./js/login.js"></script>
    <script>
        $(document).ready(function () {
            load_hotel_("#mashhadHotelsList", 271);
            load_hotel_("#KishHotelsList", 280);
            tour_();
            city_();

            $(function () {
                const $img = $(".navDropMenuimg").first(); // اگر چندتا بود، اولی
                const defaultSrc = $img.attr("src") || "";

                // اگر تصویر پیدا نشد، ادامه نده
                if (!$img.length) return;

                // Delegation برای لینک‌های داینامیک
                $(document).off("mouseenter.citypreview mouseleave.citypreview");

                $(document).on("mouseenter.citypreview", ".navDropMenu a", function () {
                    const newSrc = $(this).attr("data-img");
                    if (newSrc) $img.attr("src", newSrc);
                    else $img.attr("src", defaultSrc);
                }
                );

                // خروج از کل منو => بازگشت به پیش‌فرض
                $(document).on("mouseleave.citypreview", ".navDropMenu", function () {
                    if (defaultSrc) $img.attr("src", defaultSrc);
                });
            });



            function buildTourCard(t) {
                console.log(t);
                const dest = escapeHtml(t.DestinationCityName || "");
                const city = escapeHtml(t.OriginCityName || "");
                const sub = `تورهای ویژه + اقامت در هتل های ${
                    t.FirstHotelStar || ""
                    } ستاره`;
                const price = formatToman(t.Price);
                const hotel = escapeHtml(
                    t.FirstHotelNameFa || t.FirstHotelNameEn || ""
                );

                const imgSrc = t.DestinationCityPic
                    ? `/lipar/image.ashx?name=${encodeURIComponent(
                        t.DestinationCityPic
                    )}&v=${Date.now()}`
                    : "./images/no-hotel.jpg";
                const showBadge = !!t.IsActive;
                const badgeText = t.Status === 1 ? "پرفروش" : "ویژه";
                return ` <div class="mashhadHotelsSingle" data-tourid="${escapeHtml(
                    t.TourId
                )}" data-runid="${escapeHtml(t.RunId)}">
                <div class="tourDestImg"><img src="${imgSrc}" alt="${city}-${dest}" />
                  ${
                    showBadge
                        ? `<span class="tourDestBadge">${badgeText}</span>`
                        : ``
                    }
                </div>
                <span class="tourDestTitle">${city} - ${dest}</span>
                <span class="tourDestSub">${escapeHtml(
                        sub
                    )}${hotel ? ` - هتل ${hotel}` : ""}</span>
                <div class="tourDestBottom">
                  <span class="tourDestPrice">شروع از <b>${price}</b> تومان</span>
                  <button class="tourDestBtn" type="button"><i class="fa fa-arrow-left"></i></button>
                </div>
              </div> `;
            }
            function tour_() {
                $.ajax({
                    type: "POST",
                    url: "/lipar/Api/tour/trht/all",
                    data: JSON.stringify({ tourid: 0, min_price: 1 }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (rs) {
                        const list = rs && rs.data ? rs.data : []; // انتظار: آرایه
                        const $wrap = $("#Tour_List");
                        $wrap.empty();

                        if (!list.length) {
                            $wrap.html('<div class="text-muted">توری یافت نشد</div>');
                            return;
                        }

                        const html = list.map(buildTourCard).join("");
                        $wrap.html(html);

                        // اگر اسلایدر دارید، اینجا re-init / refresh کنید (نمونه):
                        // if (window.initTourSlider) window.initTourSlider();
                    },
                    error: function (xhr) {
                        console.log("API Error", xhr);
                    },
                });
            }


            function buildCityImgUrl(pic) {
                if (!pic) return "";
                return `/lipar/image.ashx?name=${encodeURIComponent(pic)}`;
            }
            function renderCities(list) {
                const $c1 = $("#CityCol1");
                const $c2 = $("#CityCol2");
                $c1.empty();
                $c2.empty();

                if (!list || !list.length) {
                    $c1.html('<span class="text-muted">شهری یافت نشد</span>');
                    return;
                }

                const half = Math.ceil(list.length / 2);

                list.forEach((it, idx) => {
                    const name = escapeHtml(it.dis);

                    const img = buildCityImgUrl(it.pic);
                    const a = `<a href="#" data-id="${it.id}" data-img="${escapeHtml(
                        img
                    )}">${name}</a>`;

                    (idx < half ? $c1 : $c2).append(a);
                });
            }
            function city_() {
                $.ajax({
                    type: "POST",
                    url: "/lipar/Api/hotel/list/city",
                    data: JSON.stringify({ pid: 87, top: 10 }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (rs) {
                        const list = rs && rs.data ? rs.data : [];
                        renderCities(list);
                    },
                    error: function (xhr) {
                        console.log("API Error", xhr);
                    },
                });
            }

            $(document).on("click", ".mashhadHotelsSingle .tourDestBtn", function () {
                const $card = $(this).closest(".mashhadHotelsSingle");
                const tourId = $card.data("tourid");
                const runId = $card.data("runid");
                window.location.href = `/tour/details?tourid=${encodeURIComponent(
                    tourId
                )}&runid=${encodeURIComponent(runId)}`;
            }
            );

            function load_hotel_(tag, id) {
                const data = {
                    name: "",
                    city_id: id,
                    star: 0,
                    active: 0,
                    featured: 0,
                    type_id: 0,
                };
                $.ajax({
                    type: "POST",
                    url: "/lipar/Api/hotel/list",
                    data: JSON.stringify(data),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (rs) {
                        const list = rs && rs.data ? rs.data : [];
                        const $wrap = $(tag);
                        $wrap.empty();

                        if (!list.length) {
                            $wrap.html('<div class="text-muted">هتلی یافت نشد</div>');
                            return;
                        }

                        const frag = document.createDocumentFragment();

                        list.forEach(function (it) {
                            const name = escapeHtml(it.name_fa || it.name_en || "");
                            const stars = clamp(it.star_rating, 0, 5);

                            const imgSrc = it.pic
                                ? `/lipar/image.ashx?name=${encodeURIComponent(
                                    it.pic
                                )}&v=${Date.now()}`
                                : "./images/no-hotel.jpg";
                            const addr = escapeHtml(it.address_fa || it.address_en || "");
                            const price = it.min_price ?? it.price_from ?? it.price ?? null;
                            const discountPercent =
                                it.discount_percent ?? it.discount ?? 20;
                            let starsHtml = "";
                            for (let i = 0; i < 5; i++) {
                                const op = i < stars ? "" : ' style="opacity:.20"';
                                starsHtml += `<img src="./images/star.png" alt="*"${op} />`;
                            }

                            // بخش قیمت (اگر قیمت موجود نبود، نمایش نده)
                            const priceHtml =
                                price != null && price !== ""
                                    ? `<span class="hotelPriceMain">از <span class="hotelPriceNight">${escapeHtml(
                                        price
                                    )}</span> تومان / 1 شب</span>`
                                    : "";

                            const badgeHtml =
                                discountPercent != null && discountPercent !== ""
                                    ? `<div class="hoteBadges"><div class="singleBadge">تا ${escapeHtml(
                                        discountPercent
                                    )}% تخفیف</div></div>`
                                    : "";

                            const addrHtml = addr
                                ? `<div class="hotelAddr"><span>${addr}</span></div>`
                                : "";

                            const hotelBtn = `<button class="hotelMainBtn"><i class="fa fa-arrow-left"></i></button>`;

                            const el = document.createElement("div");
                            el.className = "mashhadHotelsSingle";
                            el.innerHTML = `<img src="${escapeHtml(imgSrc)}" alt="${name}" />
                                      <div class="hotelStars">${starsHtml}</div>
                                      <span>${name}</span>
                                      ${addrHtml}
                                      ${priceHtml}
                                      <div class="hotelBottom">
                                      ${badgeHtml}
                                      ${hotelBtn}
                                      </div>
                                    `;
                            frag.appendChild(el);
                        });

                        $wrap[0].appendChild(frag);
                    },
                    error: function (xhr) {
                        alert("اشکال در اتصال به بانک اطلاعاتی");
                        console.log("خطا:", xhr.responseText);
                    },
                });
            }
        });

        function escapeHtml(s) {
            return String(s ?? "")
                .replaceAll("&", "&amp;")
                .replaceAll("<", "&lt;")
                .replaceAll(">", "&gt;")
                .replaceAll('"', "&quot;")
                .replaceAll("'", "&#39;");
        }

        function clamp(n, min, max) {
            n = Number(n);
            if (Number.isNaN(n)) n = 0;
            return Math.max(min, Math.min(max, n));
        }

        function toPersianDigits(str) {
            return String(str).replace(/\d/g, (d) => "۰۱۲۳۴۵۶۷۸۹"[d]);
        }

        function formatToman(n) {
            const x = Number(n || 0);
            const en = x.toLocaleString("en-US");
            return toPersianDigits(en);
        }
    </script>
</body>
</html>

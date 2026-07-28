<%@ Page Title="" Language="C#" MasterPageFile="~/Nrp_m_o.master"
AutoEventWireup="true" CodeFile="Tour.aspx.cs" Inherits="Tour" %>

<asp:Content ID="Content_head" ContentPlaceHolderID="head" runat="Server">
  <link rel="stylesheet" href="./style/tour.css" />
  <link rel="stylesheet" href="./style/flight.css" />
</asp:Content>
<asp:Content ID="Content_body" ContentPlaceHolderID="CPH_Body" runat="Server">
  <div class="mainContaner tourPage">
    <div class="flightPopUpDeatail">
      <div class="fpudTop">
        <span>اطلاعات و جزئیات پرواز</span>
        <div class="popUpCloseBtn"><i class="fa fa-window-close"></i></div>
      </div>
    
      <div class="fpudBody">
    
        <div class="fpudAccordion">
    
          <details class="fpudItem" open>
            <summary class="fpudHeader">
              <span class="fpudTitle">اطلاعات پرواز</span>
              <span class="fpudIcon"><i class="fa fa-chevron-down"></i></span>
            </summary>
            <div class="fpudContent">
              <div class="flightHCard" dir="rtl">

                <div class="flightHTop">
              
                  <div class="flightHSide">
                    <div class="flightHCode">THR</div>
                    <div class="flightHCity">فرودگاه مهرآباد</div>
                    <div class="flightHCountry">تهران، ایران</div>
              
                    <div class="flightHTimeBox">
                      <div class="flightHTime">11:30</div>
                      <div class="flightHDate">چهارشنبه ۱۳ اسفند</div>
                    </div>
                  </div>
              
                  <div class="flightHMid">
                    <div class="flightHLine">
                      <span class="flightHDot"></span>
                      <span class="flightHBar"></span>
                      <span class="flightHPlane"><i class="fa fa-plane" style="transform: rotate(180deg);"></i></span>
                      <span class="flightHBar"></span>
                      <span class="flightHDot"></span>
                    </div>
                    <div class="flightHDuration">۱ ساعت و ۴۵ دقیقه</div>
                  </div>
              
                  <div class="flightHSide flightHSide--left">
                    <div class="flightHCode">KIH</div>
                    <div class="flightHCity">فرودگاه جزیره کیش</div>
                    <div class="flightHCountry">جزیره کیش، ایران</div>
              
                    <div class="flightHTimeBox">
                      <div class="flightHTime">13:15</div>
                      <div class="flightHDate">چهارشنبه ۱۳ اسفند</div>
                    </div>
                  </div>
              
                </div>
              
                <div class="flightHDetails">
                  <div class="flightHItem">
                    <span class="flightHLabel">زاگرس</span>
                    <span class="flightHSub">ZV4030</span>
                  </div>
              
                  <div class="flightHItem">
                    <span class="flightHLabel">نوع هواپیما</span>
                    <span class="flightHSub">MD8</span>
                  </div>
              
                  <div class="flightHItem">
                    <span class="flightHLabel">بار مجاز</span>
                    <span class="flightHSub">20 KG</span>
                  </div>
              
                  <div class="flightHItem">
                    <span class="flightHLabel">کابین</span>
                    <span class="flightHSub">اکونومی</span>
                  </div>
              
                  <div class="flightHItem">
                    <span class="flightHLabel">کلاس پروازی</span>
                    <span class="flightHSub">HB</span>
                  </div>
                </div>
              
              </div>
            </div>
          </details>

          <details class="fpudItem">
            <summary class="fpudHeader">
              <span class="fpudTitle">جزئیات قیمت</span>
              <span class="fpudIcon"><i class="fa fa-chevron-down"></i></span>
            </summary>
            <div class="fpudContent">
              <div class="priceTables" dir="rtl">

                <!-- TABLE 1: Adult -->
                <div class="priceTableBox">
                  <table class="priceTable">
                    <tbody>
                      <tr>
                        <td class="priceLabel">مسافر بزرگسال (۲ نفر)</td>
                        <td class="priceValue"></td>
                      </tr>
                      <tr>
                        <td class="priceLabel">قیمت پایه</td>
                        <td class="priceValue">۳۳,۳۷۰,۰۰۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">مالیات و عوارض</td>
                        <td class="priceValue">۱۳,۹۳۰,۰۰۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">مالیات و خدمات</td>
                        <td class="priceValue">۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">مالیات بر ارزش افزوده</td>
                        <td class="priceValue">۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">هر بزرگسال</td>
                        <td class="priceValue">۲۳,۷۰۰,۰۰۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">مجموع بزرگسال</td>
                        <td class="priceValue">۷۴,۴۰۰,۰۰۰ ریال</td>
                      </tr>
                    </tbody>
                  </table>
                </div>
              
                <!-- TABLE 2: Child -->
                <div class="priceTableBox">
                  <table class="priceTable">
                    <tbody>
                      <tr>
                        <td class="priceLabel">مسافر کودک (۱ نفر)</td>
                        <td class="priceValue"></td>
                      </tr>
                      <tr>
                        <td class="priceLabel">قیمت پایه</td>
                        <td class="priceValue">۱۹,۷۷۰,۰۰۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">مالیات و عوارض</td>
                        <td class="priceValue">۱۳,۵۴۶,۰۰۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">مالیات و خدمات</td>
                        <td class="priceValue">۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">مالیات بر ارزش افزوده</td>
                        <td class="priceValue">۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">هر کودک</td>
                        <td class="priceValue">۳۳,۳۲۵,۰۰۰ ریال</td>
                      </tr>
                      <tr>
                        <td class="priceLabel">مجموع کودک</td>
                        <td class="priceValue">۳۳,۳۲۵,۰۰۰ ریال</td>
                      </tr>
                    </tbody>
                  </table>
                </div>
              
              </div>
            </div>
          </details>
    
          <details class="fpudItem">
            <summary class="fpudHeader">
              <span class="fpudTitle">قوانین بار</span>
              <span class="fpudIcon"><i class="fa fa-chevron-down"></i></span>
            </summary>
            <div class="fpudContent">
              <div class="barContent">
                <span>بار مجاز</span>
                <span>20 کیلوگرم</span>
              </div>
            </div>
          </details>
    
        </div>
    
      </div>

      <div class="flightPopUpDeatailPrice">
        <div class="fpudpricrRight">
          <span class="magmoo">مجموع</span>
          <span><span>37,000,000</span> تومان</span>
        </div>
        <div class="fpudpricrLeft">ادامه خرید</div>
      </div>
    </div>
    <div class="flightTopBar">
      <div class="flightTopBarRight">
        <img src="./images/logo2.png" alt="">
        <span>پرواز مستقیم</span>
      </div>
      <div class="flightTopBarLeft">
        <div class="flightTopBarLeftSingle">
          <img class="flightTopImg" src="./images/airlines/flykish.png" alt="">
          <span class="flightTopName">فلای کیش</span>
          <span class="flightTopPrice">34,000,000</span>
        </div>
        <div class="flightTopBarLeftSingle">
          <img class="flightTopImg" src="./images/airlines/ava.png" alt="">
          <span class="flightTopName">آوا</span>
          <span class="flightTopPrice">34,000,000</span>
        </div>
        <div class="flightTopBarLeftSingle">
          <img class="flightTopImg" src="./images/airlines/asman.png" alt="">
          <span class="flightTopName">آسمان</span>
          <span class="flightTopPrice">34,000,000</span>
        </div>
        <div class="flightTopBarLeftSingle">
          <img class="flightTopImg" src="./images/airlines/mahan.png" alt="">
          <span class="flightTopName">ماهان</span>
          <span class="flightTopPrice">34,000,000</span>
        </div>
        <div class="flightTopBarLeftSingle">
          <img class="flightTopImg" src="./images/airlines/merag.png" alt="">
          <span class="flightTopName">معراج</span>
          <span class="flightTopPrice">34,000,000</span>
        </div>
        <div class="flightTopBarLeftSingle">
          <img class="flightTopImg" src="./images/airlines/zagros.png" alt="">
          <span class="flightTopName">زاگرس</span>
          <span class="flightTopPrice">34,000,000</span>
        </div>
      </div>
    </div>
    <div class="tourLayout" style="margin-top: 25px;">
      <aside class="tourFilter">
        <div class="filterRow">
          <span>پرواز های ویژه</span>
          <label class="switch">
            <input type="checkbox" />
            <span class="slider"></span>
          </label>
        </div>

        <div class="filterRow">
          <span>بلیط لحظه اخری</span>
          <label class="switch">
            <input type="checkbox" />
            <span class="slider"></span>
          </label>
        </div>

        <div class="filterAccordion">
          <div class="filterSelect accordionHead">
            <span>شهر مبدا</span>
            <i class="fa fa-chevron-down"></i>
          </div>

          <div class="accordionBody">
            <select class="citySelect">
              <option value="" selected disabled>انتخاب شهر...</option>
              <option value="مشهد">مشهد</option>
              <option value="تهران">تهران</option>
              <option value="کیش">کیش</option>
              <option value="قشم">قشم</option>
              <option value="شیراز">شیراز</option>
              <option value="اصفهان">اصفهان</option>
            </select>

            <div class="selectedCities"></div>
          </div>
        </div>

        <div class="filterAccordion">
          <div class="filterSelect accordionHead">
            <span>شهر مقصد</span>
            <i class="fa fa-chevron-down"></i>
          </div>

          <div class="accordionBody">
            <select class="citySelect">
              <option value="" selected disabled>انتخاب شهر...</option>
              <option value="مشهد">مشهد</option>
              <option value="تهران">تهران</option>
              <option value="کیش">کیش</option>
              <option value="قشم">قشم</option>
              <option value="شیراز">شیراز</option>
              <option value="اصفهان">اصفهان</option>
            </select>

            <div class="selectedCities"></div>
          </div>
        </div>

        <div class="filterAccordion">
          <div class="filterSelect accordionHead">
            <span>شرکت هواپیمایی</span>
            <i class="fa fa-chevron-down"></i>
          </div>

          <div class="accordionBody">
            <select class="citySelect">
              <option value="" selected disabled>انتخاب شرکت...</option>
              <option value="ماهان ایر">ماهان ایر</option>
              <option value="کیش ایر">کیش ایر</option>
              <option value="ایران ایر تور">ایران ایر تور</option>
            </select>

            <div class="selectedCities"></div>
          </div>
        </div>

        <div class="filterAccordion">
          <div class="filterSelect accordionHead">
            <span>نوع پرواز</span>
            <i class="fa fa-chevron-down"></i>
          </div>

          <div class="accordionBody">
            <label class="accOption">
              <input type="checkbox" />
              <span>اکونومی</span>
            </label>

            <label class="accOption">
              <input type="checkbox" />
              <span>first class</span>
            </label>

            <label class="accOption">
              <input type="checkbox" />
              <span>بیزینس</span>
            </label>
          </div>
        </div>

        <div class="filterActions">
          <button class="clear">حذف فیلتر</button>
          <button class="apply">اعمال فیلتر</button>
        </div>
      </aside>
      <div class="tourList" id="TourItemsWrap">
        <div class="tourSort">
          <button class="active">ارزان‌ترین</button>
          <button>نزدیک‌ترین تاریخ</button>
          <button>گران‌ترین</button>
        </div>

        <div class="airlineCard">
          <div class="flightImage">
            <div class="flightLogoTest">
              <img src="./images/airlines/mahan.png" alt="">
            </div>
            <div class="airlineInfo" style="flex-direction: column;">
              <h3 class="airlineName">ماهان ایر</h3>
              <div class="airlineCodes">
                <span class="flightNumber">اکونومی</span>
              </div>
            </div>
          </div>
          
          <div class="flightContent">
            
            <div class="routeInfo" style="height: 100%;">
              <div class="routeSegment" style="height: 100%;">
                <div class="airlineBadges">
                  <span class="badge directFlight" style="margin-left: 0;">17 دی 1404</span>
                </div>

                <div class="cityInfo">
                  <div class="cityName">مشهد</div>
                  <div class="airportCode">10:15</div>
                </div>
                
                <div class="flightPathContainer">
                  <div class="pathLine"></div>
                  <div class="flightDurationShort">
                    <i class='fa fa-clock'></i>
                    <span>۲:۴۵</span>
                  </div>
                </div>
                
                <div class="cityInfo">
                  <div class="cityName">کیش</div>
                  <div class="airportCode">13:00</div>
                </div>
                
                <div class="routePrice">
                  <div class="priceMain">
                    <strong class="finalPrice">۵,۵۵۰,۰۰۰</strong>
                    <span class="currency">تومان</span>
                  </div>
                  <span class="pricePerPerson">هر نفر</span>
                </div>

                <div class="resFlightButton"><i class="fa fa-arrow-left"></i></div>
              </div>
            </div>
            
            <div class="actionSection">
              
              <button class="proceedBtn">
                <span>انتخاب و رزرو</span>
                <i class='fa fa-chevron-left'></i>
              </button>
            </div>
          </div>
        </div>

      </div>
    </div>
  </div>
</asp:Content>

<asp:Content ID="C_ij" ContentPlaceHolderID="CPH_js" runat="Server">
  <script src="./js/tourPage.js"></script>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Nrp_m_o.master"
    AutoEventWireup="true" CodeFile="Hotel.aspx.cs" Inherits="Hotel" %>

<asp:Content ID="Content_head" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" href="./style/hotels.css" />
</asp:Content>
<asp:Content ID="Content_body" ContentPlaceHolderID="CPH_Body" runat="Server">
    <div class="mainContaner hotelPage">
        <div class="hotelCardContainerMain">
            <div class="hotelLayout">
                <aside class="hotelFilter">
                    <h3 class="filterTitle">فیلتر هتل‌ها</h3>

                    <div class="filterAccordion cityFilter">
                        <div class="filterHead">
                            <span>شهر</span>
                            <i class="fa fa-chevron-down"></i>
                        </div>

                        <div class="filterBody">
                            <select class="citySelect">
                                <option value="" selected disabled>انتخاب شهر...</option>
                                <option value="مشهد">مشهد</option>
                                <option value="تهران">تهران</option>
                                <option value="کیش">کیش</option>
                                <option value="قشم">قشم</option>
                                <option value="شیراز">شیراز</option>
                                <option value="اصفهان">اصفهان</option>
                            </select>

                            <div class="selectedCities">
                                <!-- badges will be added here -->
                            </div>
                        </div>
                    </div>

                    <div class="filterAccordion">
                        <div class="filterHead">
                            <span>تعداد ستاره</span>
                            <i class="fa fa-chevron-down"></i>
                        </div>
                        <div class="filterBody filterBody2">
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>⭐⭐⭐⭐⭐</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>⭐⭐⭐⭐</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>⭐⭐⭐</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>⭐⭐</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>⭐</span></label>
                        </div>
                    </div>

                    <div class="filterAccordion">
                        <div class="filterHead">
                            <span>محدوده قیمت</span>
                            <i class="fa fa-chevron-down"></i>
                        </div>

                        <div class="filterBody filterBody2">
                            <div class="priceValues">
                                <span id="minPriceText">۱,۰۰۰,۰۰۰</span>
                                <span id="maxPriceText">۱۰۰,۰۰۰,۰۰۰</span>
                            </div>

                            <div class="priceRange">
                                <input type="range" id="minPrice" step="1000000" />
                                <input type="range" id="maxPrice" step="1000000" />
                                <div class="priceProgress"></div>
                            </div>
                        </div>
                    </div>

                    <div class="filterAccordion">
                        <div class="filterHead">
                            <span>نوع اقامت</span>
                            <i class="fa fa-chevron-down"></i>
                        </div>
                        <div class="filterBody">
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>BB (صبحانه)</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>HB (نیم‌پانسیون)</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>FB (فول‌برد)</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>ALL</span></label>
                        </div>
                    </div>

                    <div class="filterAccordion">
                        <div class="filterHead">
                            <span>امکانات</span>
                            <i class="fa fa-chevron-down"></i>
                        </div>
                        <div class="filterBody">
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>وای‌فای</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>استخر</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>پارکینگ</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>سالن بدنسازی</span></label>
                            <label class="accOption">
                                <input type="checkbox" />
                                <span>ترانسفر</span></label>
                        </div>
                    </div>

                    <div class="filterActions">
                        <button class="clear">حذف فیلتر</button>
                        <button class="apply">اعمال فیلتر</button>
                    </div>
                </aside>
                <div class="hotelList">
                    <div class="hotelSort">
                        <button class="active">ارزان‌ترین</button>
                        <button>گران‌ترین</button>
                        <button>بیشترین خدمات</button>
                        <button>کمترین ستاره</button>
                        <button>بیشترین ستاره</button>
                    </div>
                    <div class="hotelCard">
                        <div class="hotelCardHeader">
                            <div class="hotleTopRight">
                                <div class="hotelImage">
                                    <img src="./images/darvishi.jpg" alt="" />
                                </div>
                                <div class="hotelInfo">
                                    <div class="hotelText">
                                        <h3>هتل پانیز کیش</h3>
                                        <div class="hotelStars">
                                            <i class="fa fas-star"></i>
                                            <i class="fa fas-star"></i>
                                        </div>
                                        <div class="hotelMeta">
                                            <span>۳ شب اقامت</span>
                                            <span>(BB)</span>
                                            <span>فقط صبحانه</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="hotelPriceBox">
                                <button class="downloadBtn">
                                    <a href="./Hotel_s.aspx">مشاهده اطلاعات هتل</a>
                                </button>
                                <span class="price">۱۲,۹۰۰,۰۰۰ تومان</span>
                            </div>
                        </div>
                        <div class="hotelCollapse">
                            <button
                                type="button"
                                class="hotelCollapseHead"
                                aria-expanded="false">
                                <span>رزرو سریع</span>
                                <i class="fa fa-chevron-down"></i>
                            </button>

                            <div class="hotelCollapseBody" aria-hidden="true">
                                <div class="singleHotelsRes">
                                    <span class="singleHotelsResName">اتاق دبل دونفره</span>
                                    <div class="singleHotelResSel">
                                        <span class="singleHotelResSelTed"><span>2</span>نفره</span>
                                        <span>/</span>
                                        <select name="boardSelect" id="boardSelect">
                                            <option value="1">با صبحانه</option>
                                            <option value="2">با نهار</option>
                                            <option value="3">با شام</option>
                                            <option value="4">با نهار و شام</option>
                                        </select>
                                    </div>
                                    <span class="singleHotelsResPrice"><span class="mainPriceHotel">3,700,000</span>تومان</span>
                                    <button class="resBtnSubMain">رزرو اتاق</button>
                                </div>
                                <div class="singleHotelsRes">
                                    <span class="singleHotelsResName">اتاق دبل دونفره</span>
                                    <div class="singleHotelResSel">
                                        <span class="singleHotelResSelTed"><span>2</span>نفره</span>
                                        <span>/</span>
                                        <select name="boardSelect" id="boardSelect">
                                            <option value="1">با صبحانه</option>
                                            <option value="2">با نهار</option>
                                            <option value="3">با شام</option>
                                            <option value="4">با نهار و شام</option>
                                        </select>
                                    </div>
                                    <span class="singleHotelsResPrice"><span class="mainPriceHotel">3,700,000</span>تومان</span>
                                    <button class="resBtnSubMain">رزرو اتاق</button>
                                </div>
                                <div class="singleHotelsRes">
                                    <span class="singleHotelsResName">اتاق دبل دونفره</span>
                                    <div class="singleHotelResSel">
                                        <span class="singleHotelResSelTed"><span>2</span>نفره</span>
                                        <span>/</span>
                                        <select name="boardSelect" id="boardSelect">
                                            <option value="1">با صبحانه</option>
                                            <option value="2">با نهار</option>
                                            <option value="3">با شام</option>
                                            <option value="4">با نهار و شام</option>
                                        </select>
                                    </div>
                                    <span class="singleHotelsResPrice"><span class="mainPriceHotel">3,700,000</span>تومان</span>
                                    <button class="resBtnSubMain">رزرو اتاق</button>
                                </div>
                                <div class="singleHotelsRes">
                                    <span class="singleHotelsResName">اتاق دبل دونفره</span>
                                    <div class="singleHotelResSel">
                                        <span class="singleHotelResSelTed"><span>2</span>نفره</span>
                                        <span>/</span>
                                        <select name="boardSelect" id="boardSelect">
                                            <option value="1">با صبحانه</option>
                                            <option value="2">با نهار</option>
                                            <option value="3">با شام</option>
                                            <option value="4">با نهار و شام</option>
                                        </select>
                                    </div>
                                    <span class="singleHotelsResPrice"><span class="mainPriceHotel">3,700,000</span>تومان</span>
                                    <button class="resBtnSubMain">رزرو اتاق</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="hotelCard">
                        <div class="hotelCardHeader">
                            <div class="hotleTopRight">
                                <div class="hotelImage">
                                    <img src="./images/darvishi.jpg" alt="" />
                                </div>
                                <div class="hotelInfo">
                                    <div class="hotelText">
                                        <h3>هتل پانیز کیش</h3>
                                        <div class="hotelStars">
                                            <i class="fa fas-star"></i>
                                            <i class="fa fas-star"></i>
                                        </div>
                                        <div class="hotelMeta">
                                            <span>۳ شب اقامت</span>
                                            <span>(BB)</span>
                                            <span>فقط صبحانه</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="hotelPriceBox">
                                <button class="downloadBtn">مشاهده اطلاعات هتل</button>
                                <span class="price">۱۲,۹۰۰,۰۰۰ تومان</span>
                            </div>
                        </div>
                        <div class="hotelCollapse">
                            <button
                                type="button"
                                class="hotelCollapseHead"
                                aria-expanded="false">
                                <span>رزرو سریع</span>
                                <i class="fa fa-chevron-down"></i>
                            </button>

                            <div class="hotelCollapseBody" aria-hidden="true">
                                <div class="singleHotelsRes">
                                    <span class="singleHotelsResName">اتاق دبل دونفره</span>
                                    <div class="singleHotelResSel">
                                        <span class="singleHotelResSelTed"><span>2</span>نفره</span>
                                        <span>/</span>
                                        <select name="boardSelect" id="boardSelect">
                                            <option value="1">با صبحانه</option>
                                            <option value="2">با نهار</option>
                                            <option value="3">با شام</option>
                                            <option value="4">با نهار و شام</option>
                                        </select>
                                    </div>
                                    <span class="singleHotelsResPrice"><span class="mainPriceHotel">3,700,000</span>تومان</span>
                                    <button class="resBtnSubMain">رزرو اتاق</button>
                                </div>
                                <div class="singleHotelsRes">
                                    <span class="singleHotelsResName">اتاق دبل دونفره</span>
                                    <div class="singleHotelResSel">
                                        <span class="singleHotelResSelTed"><span>2</span>نفره</span>
                                        <span>/</span>
                                        <select name="boardSelect" id="boardSelect">
                                            <option value="1">با صبحانه</option>
                                            <option value="2">با نهار</option>
                                            <option value="3">با شام</option>
                                            <option value="4">با نهار و شام</option>
                                        </select>
                                    </div>
                                    <span class="singleHotelsResPrice"><span class="mainPriceHotel">3,700,000</span>تومان</span>
                                    <button class="resBtnSubMain">رزرو اتاق</button>
                                </div>
                                <div class="singleHotelsRes">
                                    <span class="singleHotelsResName">اتاق دبل دونفره</span>
                                    <div class="singleHotelResSel">
                                        <span class="singleHotelResSelTed"><span>2</span>نفره</span>
                                        <span>/</span>
                                        <select name="boardSelect" id="boardSelect">
                                            <option value="1">با صبحانه</option>
                                            <option value="2">با نهار</option>
                                            <option value="3">با شام</option>
                                            <option value="4">با نهار و شام</option>
                                        </select>
                                    </div>
                                    <span class="singleHotelsResPrice"><span class="mainPriceHotel">3,700,000</span>تومان</span>
                                    <button class="resBtnSubMain">رزرو اتاق</button>
                                </div>
                                <div class="singleHotelsRes">
                                    <span class="singleHotelsResName">اتاق دبل دونفره</span>
                                    <div class="singleHotelResSel">
                                        <span class="singleHotelResSelTed"><span>2</span>نفره</span>
                                        <span>/</span>
                                        <select name="boardSelect" id="boardSelect">
                                            <option value="1">با صبحانه</option>
                                            <option value="2">با نهار</option>
                                            <option value="3">با شام</option>
                                            <option value="4">با نهار و شام</option>
                                        </select>
                                    </div>
                                    <span class="singleHotelsResPrice"><span class="mainPriceHotel">3,700,000</span>تومان</span>
                                    <button class="resBtnSubMain">رزرو اتاق</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="C_is" ContentPlaceHolderID="CPH_js" runat="Server">
    <script src="./js/hotelpage.js"></script>
    <script>
        $(document).ready(function () {
            Hotel_(0);
            function Hotel_(id) {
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
                       
                        console.log(list);
                    },
                    error: function (xhr) {
                        console.log("API Error", xhr);
                    },
                });
            }
        });
    </script>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Nrp_m_o.master"
    AutoEventWireup="true" CodeFile="Tour.aspx.cs" Inherits="Tour" %>

<asp:Content ID="Content_head" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" href="./style/tour.css" />
</asp:Content>
<asp:Content ID="Content_body" ContentPlaceHolderID="CPH_Body" runat="Server">
    <div class="mainContaner tourPage">
        <div class="tourLayout">
            <aside class="tourFilter">
                <div class="filterRow">
                    <span>تورهای ویژه</span>
                    <label class="switch">
                        <input type="checkbox" />
                        <span class="slider"></span>
                    </label>
                </div>

                <div class="filterRow">
                    <span>تورهای اقساطی</span>
                    <label class="switch">
                        <input type="checkbox" />
                        <span class="slider"></span>
                    </label>
                </div>

                <div class="filterRow">
                    <span>تورهای دارای ظرفیت</span>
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
                        <span>تعداد شب</span>
                        <i class="fa fa-chevron-down"></i>
                    </div>

                    <div class="accordionBody">
                        <label class="accOption">
                            <input type="checkbox" />
                            <span>۳ شب</span>
                        </label>

                        <label class="accOption">
                            <input type="checkbox" />
                            <span>۴ شب</span>
                        </label>

                        <label class="accOption">
                            <input type="checkbox" />
                            <span>۵ شب</span>
                        </label>

                        <label class="accOption">
                            <input type="checkbox" />
                            <span>۶ شب</span>
                        </label>

                        <label class="accOption">
                            <input type="checkbox" />
                            <span>۷ شب</span>
                        </label>
                    </div>
                </div>

                <div class="filterAccordion">
                    <div class="filterSelect accordionHead">
                        <span>ترانسفر</span>
                        <i class="fa fa-chevron-down"></i>
                    </div>

                    <div class="accordionBody">
                        <label class="accOption">
                            <input type="checkbox" />
                            <span>هواپیمایی</span>
                        </label>

                        <label class="accOption">
                            <input type="checkbox" />
                            <span>قطار</span>
                        </label>

                        <label class="accOption">
                            <input type="checkbox" />
                            <span>اتوبوس</span>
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

                <div class="tourItem">
                    <div class="tourPrice tourPriceWithImage">
                        <div class="tourPriceImage">
                            <img src="./images/tourTest.jpg" alt="تور آنتالیا" />
                            <span class="tourPriceBadge">پیشنهاد ویژه</span>
                        </div>
                    </div>

                    <div class="tourInfo">
                        <div class="tourMeta">
                            <span><i class="fa fa-moon"></i>۶ شب</span>
                            <span><i class="fa fa-calendar"></i>اسفند ۱۴۰۴</span>
                        </div>

                        <h3 class="tourTitle">تور آنتالیا پرواز پگاسوس (نوروز ۱۴۰۵)</h3>

                        <div class="tourMoreInfo">
                            <div class="tourTags">
                                <!-- <span class="tag installment">قسطی</span>
                                    <span class="tag special">نوروزی</span>
                                    <span class="warn">5 نفر مانده</span> -->
                            </div>

                            <div class="tourPriceContent">
                                <span>قیمت از</span>
                                <strong>۵۸,۹۵۰,۰۰۰ تومان</strong>
                            </div>
                        </div>

                        <div class="tourDetailsBox">
                            <div class="detailItem">
                                <span class="detailIcon go"><i class="fa fa-arrow-left"></i></span>
                                <div class="detailText">
                                    <small>پرواز رفت</small>
                                    <strong>پگاسوس</strong>
                                </div>
                            </div>

                            <div class="detailItem">
                                <span class="detailIcon back"><i class="fa fa-arrow-right"></i></span>
                                <div class="detailText">
                                    <small>پرواز برگشت</small>
                                    <strong>ترکیش</strong>
                                </div>
                            </div>

                            <div class="detailItem hotel">
                                <span class="detailIcon"><i class="fa fa-building"></i></span>
                                <div class="detailText">
                                    <small>هتل</small>
                                    <strong>Rixos Premium Belek</strong>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="tourItem">
                    <div class="tourPrice tourPriceWithImage">
                        <div class="tourPriceImage">
                            <img src="./images/tourTest.jpg" alt="تور آنتالیا" />
                            <span class="tourPriceBadge">پیشنهاد ویژه</span>
                        </div>
                    </div>

                    <div class="tourInfo">
                        <div class="tourMeta">
                            <span><i class="fa fa-moon"></i>۶ شب</span>
                            <span><i class="fa fa-calendar"></i>اسفند ۱۴۰۴</span>
                        </div>

                        <h3 class="tourTitle">تور آنتالیا پرواز پگاسوس (نوروز ۱۴۰۵)</h3>

                        <div class="tourMoreInfo">
                            <div class="tourTags">
                                <span class="tag installment">قسطی</span>
                                <span class="tag special">نوروزی</span>
                                <span class="warn">5 نفر مانده</span>
                            </div>

                            <div class="tourPriceContent">
                                <span>قیمت از</span>
                                <strong>۵۸,۹۵۰,۰۰۰ تومان</strong>
                            </div>
                        </div>

                        <div class="tourDetailsBox">
                            <div class="detailItem">
                                <span class="detailIcon go"><i class="fa fa-arrow-left"></i></span>
                                <div class="detailText">
                                    <small>پرواز رفت</small>
                                    <strong>پگاسوس</strong>
                                </div>
                            </div>

                            <div class="detailItem">
                                <span class="detailIcon back"><i class="fa fa-arrow-right"></i></span>
                                <div class="detailText">
                                    <small>پرواز برگشت</small>
                                    <strong>ترکیش</strong>
                                </div>
                            </div>

                            <div class="detailItem hotel">
                                <span class="detailIcon"><i class="fa fa-building"></i></span>
                                <div class="detailText">
                                    <small>هتل</small>
                                    <strong>Rixos Premium Belek</strong>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="C_ij" ContentPlaceHolderID="CPH_js" runat="Server">
    <script src="./js/tourPage.js"></script>
    <script>
        $(document).ready(function () {
            tour_();

            function buildTourItem(it) {
                const imgSrc = imgUrlFromPic(it.DestinationCityPic);
                const badge = it.Status == 1 && it.IsActive ? "پیشنهاد ویژه" : "";
                return `
                    <div class="tourItem" data-tourid="${escapeHtml(
                    it.TourId
                )}" data-runid="${escapeHtml(it.RunId)}">
                    <div class="tourPrice tourPriceWithImage">
                        <div class="tourPriceImage">
                        <img src="${imgSrc}" alt="${escapeHtml(it.DestinationCityName || "")}" />
                        ${
                    badge
                        ? `<span class="tourPriceBadge">${badge}</span>`
                        : ``
                    }
                        </div>
                    </div>

                    <div class="moreTourInfBtn"><i class="fa fa-arrow-left"></i></div>

      <div class="tourInfo">
        <div class="tourMeta">
          <span><i class="fa fa-moon"></i> ${toPersianDigits(
                        it.Nights || 0
                    )} شب</span>
          <div class="tourDateInf">
            <span><i class="fa fa-calendar"></i> ${escapeHtml(
                        formatPersianMonthYear(it.StartDT)
                    )}<i class="fa fa-arrow-left dateArrIcon"></i>
                ${escapeHtml(formatPersianMonthYear(it.EndDT))}
            </span>
          </div>
        </div>

        <h3 class="tourTitle"> <span class="mainTourTitle"> ${
                    it.DestinationCityName
                    } </span>  از ${it.OriginCityName} 
            ( ${escapeHtml(it.Title || "")} )</h3>

        <div class="tourMoreInfo">
          <div class="tourTags">${it.Notes} </div>

          <div class="tourPriceContent">
            <span>قیمت </span>
            <strong>${formatToman(it.Price)} تومان</strong>
          </div>
        </div>

        <div class="tourDetailsBox">
          <div class="detailItem">
            <span class="detailIcon go"><i class="fa fa-arrow-left"></i></span>
            <div class="detailText">
              <small>رفت</small>
              <strong>${escapeHtml(it.Go_CarrierName || "—")}</strong>
            </div>
          </div>

          <div class="detailItem">
            <span class="detailIcon back"><i class="fa fa-arrow-right"></i></span>
            <div class="detailText">
              <small>برگشت</small>
              <strong>${escapeHtml(it.Back_CarrierName || "—")}</strong>
            </div>
          </div>

          <div class="detailItem hotel">
            <span class="detailIcon"><i class="fa fa-building"></i></span>
            <div class="detailText">
              <small>هتل</small>
              <strong>${escapeHtml(
                        it.FirstHotelNameFa || it.FirstHotelNameEn || "—"
                    )}</strong>
            </div>
          </div>
        </div>
      </div>
    </div>
  `;
            }
            function tour_() {
                $.ajax({
                    type: "POST",
                    url: "/lipar/Api/tour/trht/all",
                    data: JSON.stringify({ tourid: 0, min_price: 0 }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (rs) {
                        const list = rs && rs.data ? rs.data : [];
                        const $wrap = $("#TourItemsWrap"); // کانتینر خودتان
                        //  $wrap.empty();

                        if (!list.length) {
                            $wrap.html('<div class="text-muted">توری یافت نشد</div>');
                            return;
                        }

                        $wrap.html(list.map(buildTourItem).join(""));
                    },
                    error: function (xhr) {
                        console.log("API Error", xhr);
                    },
                });
            }
               
         
        });

   
       

        function formatPersianMonthYear(iso) {
            if (!iso) return "";
            try {
                const d = new Date(iso);
                return new Intl.DateTimeFormat("fa-IR-u-ca-persian", {
                    day: "numeric",
                    month: "long",
                    year: "numeric",
                }).format(d);
            } catch {
                return "";
            }
        }
    </script>
</asp:Content>

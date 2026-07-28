<%@ Page Title="" Language="C#" AutoEventWireup="true"
CodeFile="FinalSub.aspx.cs" Inherits="FinalSub" %>

<!DOCTYPE html>
<html lang="fa" dir="rtl">
  <head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Document</title>
    <link rel="stylesheet" href="./style/products.css" />
  </head>
  <body>
    <form id="form1" runat="server">
      <div class="topHeader">
        <div class="topLogo">
          <img src="./images/logo.png" alt="" />
          <span>نگین رز پاژ</span>
        </div>
        <div class="topLevels">
          <div class="singleLevel active">
            <i class="bx bxs-check-square"></i>
            <span>انتخاب هتل و اتاق</span>
          </div>
          <div class="topSeprator active"></div>
          <div class="singleLevel active">
            <i class="bx bxs-group"></i>
            <span>اطلاعات مسافران</span>
          </div>
          <div class="topSeprator active"></div>
          <div class="singleLevel active">
            <i class="bx bxs-file"></i>
            <span>تایید نهایی</span>
          </div>
          <div class="topSeprator"></div>
          <div class="singleLevel">
            <i class="bx bxs-credit-card"></i>
            <span>پرداخت</span>
          </div>
          <div class="topSeprator"></div>
          <div class="singleLevel">
            <i class="bx bxs-coupon"></i>
            <span>صدور واچر</span>
          </div>
        </div>
      </div>
      <div class="mainContainer">
        <div class="guestInfoCont">
          <div class="roomInfo">
            <span class="roomInfoTitle">اطلاعات هتل</span>
            <div class="secTitleSep"></div>
            <div class="mainRoomInf">
              <div class="hotelInf">
                <span class="hotelName">هتل دیپلمات مشهد</span>
                <span class="hotelAddr"
                  >آدرس هتل :
                  <span class="mainAddr"
                    >مشهد، میدان راه‌آهن، ابتدای بلوار کامیاب، نبش کامیاب
                    ۳۲</span
                  ></span
                >
              </div>
              <div class="mainSecSep"></div>
              <div class="hotelInOut">
                <div class="hotleTimeCont">
                  <span class="hotelTimeTitle"
                    ><i class="bx bxs-calendar"></i>تاریخ ورود</span
                  >
                  <span>5 دی 1404 - ساعت 12:00</span>
                </div>
                <div class="hotleTimeCont">
                  <span class="hotelTimeTitle"
                    ><i class="bx bxs-calendar"></i>تاریخ خروج</span
                  >
                  <span>7 دی 1404 - ساعت 12:00</span>
                </div>
              </div>
              <div class="mainSecSep"></div>
              <div class="hotelPrice">
                <span class="hotelPriceTitle">مجموع قابل پرداخت</span>
                <span class="hotelPriceMain"><span>3,700,000</span>تومان</span>
              </div>
            </div>
          </div>
          <div class="personFinalSub">
            <div class="finalSubCard">
              <div class="finalSubHeader">
                <div class="finalSubTitle">
                  <i class="bx bxs-hotel"></i>
                  <span>مشخصات اتاق و مسافران</span>
                </div>

                <!-- <button class="finalSubEditBtn" type="button">
                <i class="bx bxs-edit"></i>
                ویرایش مسافران
              </button> -->
              </div>

              <div class="finalSubBody">
                <div class="finalSubInfoGrid">
                  <div class="finalSubInfoCol">
                    <div class="finalSubInfoItem">
                      <span class="finalSubLabel">تلفن تماس:</span>
                      <span class="finalSubValue">۰۹۱۵۰۵۱۰۵۱۸۵</span>
                    </div>

                    <div class="finalSubInfoItem">
                      <span class="finalSubLabel">نام اتاق:</span>
                      <span class="finalSubValue"
                        >اتاق دو تخته برای یک نفر نرمال</span
                      >
                    </div>
                  </div>

                  <div class="finalSubInfoCol">
                    <div class="finalSubInfoItem">
                      <span class="finalSubLabel">اطلاعات سرپرست:</span>
                      <span class="finalSubValue">علی هوشیار</span>
                    </div>

                    <div class="finalSubInfoItem">
                      <span class="finalSubLabel">تعداد مسافران:</span>
                      <span class="finalSubValue">۱ نفر</span>
                    </div>
                  </div>
                </div>

                <div class="finalSubBadgeRow">
                  <span class="finalSubBadge">به همراه صبحانه</span>
                </div>

                <div class="finalSubTableWrap">
                  <table class="finalSubTable">
                    <thead>
                      <tr>
                        <th>نوع مسافر</th>
                        <th>نام مسافر</th>
                        <th>کد ملی</th>
                        <th>جنسیت</th>
                      </tr>
                    </thead>
                    <tbody>
                      <tr>
                        <td>بزرگسال</td>
                        <td>علی هوشیار</td>
                        <td>0920000000</td>
                        <td>مرد</td>
                      </tr>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
          </div>
          <div class="buttunCont">
            <button class="subBtn">تایید و ادامه</button>
          </div>
        </div>
      </div>
    </form>
  </body>
</html>

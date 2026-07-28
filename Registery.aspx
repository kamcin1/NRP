<%@ Page Title="" Language="C#" AutoEventWireup="true"
CodeFile="Registery.aspx.cs" Inherits="Registery" %>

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
          <div class="topSeprator"></div>
          <div class="singleLevel">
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
          <div class="personsCont">
            <div class="personInfo">
              <span class="personInfoTitle">بزرگسال</span>
              <span class="personInfoDesc">سرپرست</span>
              <div class="personInfoMain" action="">
                <input
                  type="text"
                  name="firstName"
                  id="firstName"
                  class="formPersonInf"
                  placeholder="نام"
                />
                <input
                  type="text"
                  name="lastName"
                  id="lastName"
                  class="formPersonInf"
                  placeholder="نام خانوادگی"
                />
                <select name="gens" id="gens" class="formPersonInf">
                  <option value="0">جنسیت</option>
                  <option value="1">مرد</option>
                  <option value="2">زن</option>
                </select>
                <input
                  type="text"
                  name="meli"
                  id="meli"
                  class="formPersonInf"
                  placeholder="کد ملی"
                />
                <input
                  type="text"
                  name="phone"
                  id="phone"
                  class="formPersonInf"
                  placeholder="شماره تماس"
                />
              </div>
            </div>
            <div class="personInfo">
              <span class="personInfoTitle">بزرگسال</span>
              <span class="personInfoDesc">همراه</span>
              <div class="personInfoMain" action="">
                <input
                  type="text"
                  name="firstName"
                  id="firstName"
                  class="formPersonInf"
                  placeholder="نام"
                />
                <input
                  type="text"
                  name="lastName"
                  id="lastName"
                  class="formPersonInf"
                  placeholder="نام خانوادگی"
                />
                <select name="gens" id="gens" class="formPersonInf">
                  <option value="0">جنسیت</option>
                  <option value="1">مرد</option>
                  <option value="2">زن</option>
                </select>
                <input
                  type="text"
                  name="meli"
                  id="meli"
                  class="formPersonInf"
                  placeholder="کد ملی"
                />
              </div>
            </div>
            <div class="personInfo">
              <span class="personInfoTitle">کودک</span>
              <span class="personInfoDesc">4 تا 12 سال</span>
              <div class="personInfoMain" action="">
                <input
                  type="text"
                  name="firstName"
                  id="firstName"
                  class="formPersonInf"
                  placeholder="نام"
                />
                <input
                  type="text"
                  name="lastName"
                  id="lastName"
                  class="formPersonInf"
                  placeholder="نام خانوادگی"
                />
                <select name="gens" id="gens" class="formPersonInf">
                  <option value="0">جنسیت</option>
                  <option value="1">مرد</option>
                  <option value="2">زن</option>
                </select>
                <input
                  type="text"
                  name="meli"
                  id="meli"
                  class="formPersonInf"
                  placeholder="کد ملی"
                />
              </div>
            </div>
            <div class="personInfo">
              <span class="personInfoTitle">خردسال</span>
              <span class="personInfoDesc">زیر 4 سال</span>
              <div class="personInfoMain" action="">
                <input
                  type="text"
                  name="firstName"
                  id="firstName"
                  class="formPersonInf"
                  placeholder="نام"
                />
                <input
                  type="text"
                  name="lastName"
                  id="lastName"
                  class="formPersonInf"
                  placeholder="نام خانوادگی"
                />
                <select name="gens" id="gens" class="formPersonInf">
                  <option value="0">جنسیت</option>
                  <option value="1">مرد</option>
                  <option value="2">زن</option>
                </select>
                <input
                  type="text"
                  name="meli"
                  id="meli"
                  class="formPersonInf"
                  placeholder="کد ملی"
                />
              </div>
            </div>
          </div>
          <div class="buttunCont">
            <button class="subBtn">
              <a href="./FinalSub.aspx">تایید و ادامه</a>
            </button>
          </div>
        </div>
      </div>
    </form>
  </body>
</html>

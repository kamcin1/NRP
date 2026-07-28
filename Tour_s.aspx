<%@ Page Title="" Language="C#" MasterPageFile="~/Nrp_m_o.master"
AutoEventWireup="true" CodeFile="Tour_s.aspx.cs" Inherits="Tour_s" %>

<asp:Content ID="Content_head" ContentPlaceHolderID="head" runat="Server">
  <link rel="stylesheet" href="./style/singleHotel.css" />
</asp:Content>
<asp:Content ID="Content_body" ContentPlaceHolderID="CPH_Body" runat="Server">
  <div class="SingleHotelContaner">
    <div class="SingleHotelGal">
      <div class="SHGImg1"></div>
      <div class="SHGImg2"></div>
      <div class="SHGImg3"></div>
      <div class="SHGImg4"></div>
    </div>
  </div>
  <div class="selectTour">
    <!-- <div class="tarikh">
        <span>انتخاب تاریخ برگزاری تور</span>
      </div>
      <div class="tedadNafar">
        <span>تعداد مسافران</span>
      </div> -->
    <div class="geymat">
      <span class="geymatMain"
        ><span class="geymatPrice">32,500,000</span>تومان</span
      >
    </div>
    <button class="chooseTour">ادامه فرایند</button>
  </div>
  <div class="contentContainer">
    <div class="tourTitle">
      <span>تور 4 روزه بوشهر</span>
    </div>
    <div class="tourInfo">
      <div class="singleTourInfo">
        <span>3 شب اقامت در هتل 3 ستاره</span>
      </div>
      <div class="singleTourInfo">
        <span>سفر با قطار</span>
      </div>
      <div class="singleTourInfo">
        <span>صبحانه به تعداد شب های اقامت</span>
      </div>
      <div class="singleTourInfo">
        <span>4 روز و 3 شب</span>
      </div>
    </div>
    <div class="khadamat">
      <span class="emkanatTitle">خدمات تور</span>
      <ul class="khadamatUl">
        <li>مسافرت با قطار 4 ستاره به شهر زیبای بوشهر</li>
        <li>3 شب اقامت در هتل بوشهر</li>
        <li>لورم ایپسوم متن ساختگی با تولید سادگی نامفهوم</li>
        <li>در هتل های بوشهر</li>
        <li>
          و برگشت فرودگاهی راهنمای مجرب فارسی زبان و راهنمای محلی ترانسفرهای بین
        </li>
        <li>
          لورم ایپسوم متن ساختگی با تولید سادگی نامفهوم از صنعت چاپ و با استفاده
          از طراحان گرافیک است
        </li>
      </ul>
    </div>
    <div class="barname">
      <span class="emkanatTitle">برنامه سفر</span>
      <div class="barnameCont">
        <div class="barnameSingle">
          <div class="barnameTxt">
            <span class="barnameTitle">روز اول</span>
            <span>حرکت به سمت بوشهر با قطار 4 ستاره و تحویل اتاق ها</span>
          </div>
          <img class="barnameImg" src="./images/placeHolder.jpg" alt="" />
        </div>
        <div class="barnameSingle">
          <div class="barnameTxt">
            <span class="barnameTitle">روز دوم</span>
            <span>حرکت به سمت بوشهر با قطار 4 ستاره و تحویل اتاق ها</span>
          </div>
          <img class="barnameImg" src="./images/placeHolder.jpg" alt="" />
        </div>
        <div class="barnameSingle">
          <div class="barnameTxt">
            <span class="barnameTitle">روز سوم</span>
            <span>حرکت به سمت بوشهر با قطار 4 ستاره و تحویل اتاق ها</span>
          </div>
          <img class="barnameImg" src="./images/placeHolder.jpg" alt="" />
        </div>
        <div class="barnameSingle">
          <div class="barnameTxt">
            <span class="barnameTitle">روز چهارم</span>
            <span>حرکت به سمت بوشهر با قطار 4 ستاره و تحویل اتاق ها</span>
          </div>
          <img class="barnameImg" src="./images/placeHolder.jpg" alt="" />
        </div>
      </div>
    </div>
  </div>
</asp:Content>
<asp:Content ID="Content_js" ContentPlaceHolderID="CPH_js" runat="Server">
</asp:Content>

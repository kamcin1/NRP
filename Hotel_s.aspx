<%@ Page Title="" Language="C#" MasterPageFile="~/Nrp_m_o.master"
AutoEventWireup="true" CodeFile="Hotel_s.aspx.cs" Inherits="Hotel_s" %>

<asp:Content ID="Content_head" ContentPlaceHolderID="head" runat="Server">
  <link rel="stylesheet" href="./style/singleHotel.css" />
</asp:Content>
<asp:Content ID="Content_body" ContentPlaceHolderID="CPH_Body" runat="Server">
  <div class="SingleHotelContaner">
    <div class="SingleHotelGal">
      <div class="SHGImg1"><img class="singleHotelImg" src="./images/hotelSample2.jpg" alt=""></div>
      <div class="SHGImg2"><img class="singleHotelImg" src="./images/hotelSample3.jpg" alt=""></div>
      <div class="SHGImg3"><img class="singleHotelImg" src="./images/hotelSample4.jpg" alt=""></div>
      <div class="SHGImg4"><img class="singleHotelImg" src="./images/hotelSample1.jpg" alt=""></div>
    </div>
  </div>
  <div class="contentContainer">
    <div class="hotelTitle">
      <span>هتل استقلال تهران</span>
      <div class="hotelInfosTitle">
        <div class="singleHIT">
          <img src="./images/dstar.png" alt="" />
          <span>5 ستاره</span>
        </div>
        <div class="singleHIT">
          <span class="SingleHITBolder">4.8</span>
          <span class="SingleHITNarrow">امتیاز کاربران</span>
        </div>
        <div class="singleHIT">
          <span class="SingleHITNarrow"
            >مشهد، انتهای بازار رضا،‌ میدان 17 شهریور، نبش دانش شرقی</span
          >
        </div>
      </div>
    </div>
    <div class="hotelDescription">
      <p>هتل استقلال تهران یکی از قدیمی‌ترین و معتبرترین هتل‌های پنج‌ستاره کشور است و در منطقه‌ای خوش‌آب‌وهوا در شمال تهران قرار دارد. این هتل از دو برج شرقی و غربی تشکیل شده و اتاق‌ها و سوئیت‌های متنوعی با چشم‌انداز زیبای شهر و کوه‌های البرز ارائه می‌دهد. وجود سالن‌های همایش بزرگ و مجهز باعث شده هتل استقلال انتخاب اول بسیاری از کنفرانس‌ها، سمینارها و رویدادهای رسمی باشد. همچنین امکانات رفاهی مثل استخر، سونا، سالن بدنسازی، کافی‌شاپ و رستوران‌های ایرانی و بین‌المللی، اقامت را برای مسافران کاری و تفریحی راحت‌تر می‌کند.</p>
    </div>
    <div class="emkanat">
      <span class="emkanatTitle">امکانات و ویژگی ها</span>
      <div class="emkanatCont">
        <div class="emkanatCol">
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
        </div>
        <div class="emkanatCol">
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
        </div>
        <div class="emkanatCol">
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
        </div>
        <div class="emkanatCol">
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
          <div class="emkanatRow">
            <img src="./images/check.png" alt="" />
            <span>خدمات اینترنت بی‌سیم (WiFi)</span>
          </div>
        </div>
      </div>
    </div>
    <div class="rooms">
      <span class="emkanatTitle">اتاق ها</span>
      <div class="roomsCont">
        <div class="singleRoom">

          <div class="roomImgBox">
            <img class="roomMainImg" src="./images/hotelSample4.jpg" alt="room image" />
          </div>
        
          <div class="roomInfos">
            <span class="roomTitle">دوتخته برای یک نفر</span>
        
            <div class="roomZarf">
              <img src="./images/zarf.png" alt="" />
              <span><span class="tedadZrf">2</span>نفر</span>
            </div>
        
            <div class="roomZarf">
              <img src="./images/food.png" alt="" />
              <span>صبحانه + یک وعده نهار</span>
            </div>
        
            <button class="seeRoomImg">مشاهده تصاویر</button>
          </div>
        
          <div class="roomOptions">        
            <label class="radioCard">
              <input type="radio" name="roomService" value="breakfast" checked />
              <span class="radioContent">
                <img class="iconImg" src="./images/breakfast.png" alt="" />
                <span class="text">صبحانه</span>
              </span>
            </label>
        
            <label class="radioCard">
              <input type="radio" name="roomService" value="lunch" />
              <span class="radioContent">
                <img class="iconImg" src="./images/lunch.png" alt="" />
                <span class="text">نهار</span>
              </span>
            </label>
        
            <label class="radioCard">
              <input type="radio" name="roomService" value="dinner" />
              <span class="radioContent">
                <img class="iconImg" src="./images/dinner.png" alt="" />
                <span class="text">شام</span>
              </span>
            </label>
        
            <label class="radioCard">
              <input type="radio" name="roomService" value="transfer" />
              <span class="radioContent">
                <img class="iconImg" src="./images/transfer.png" alt="" />
                <span class="text">ترانسفر</span>
              </span>
            </label>
          </div>
        
          <div class="roomRes">
            <span class="roomInfRes">قیمت برای یک شب</span>
            <span class="roomPrice">
              <span class="mainPrice">5,300,000</span>تومان
            </span>
            <button class="mainResBtn"><a href="./Registery.aspx">رزرو اتاق</a></button>
          </div>
        
        </div>
      </div>
      <div class="moreRoomBtn">
        <button class="moreRoomMainBtn">مشاهده باقی اتاق ها</button>
      </div>
    </div>
    <div class="hotelGallery">
      <span class="emkanatTitle">گالری تصاویر</span>
      <div class="hotelGalleryMain">
        <div class="hotelGalleryImages">
          <img class="mainHotelImg" src="./images/hoteltest.jpg" alt="" />
          <img class="mainHotelImg" src="./images/hoteltest.jpg" alt="" />
          <img class="mainHotelImg" src="./images/hoteltest.jpg" alt="" />
          <img class="mainHotelImg" src="./images/hoteltest.jpg" alt="" />
          <img class="mainHotelImg" src="./images/hoteltest.jpg" alt="" />
        </div>
        <div class="hotelGalleryDots">
          <div class="hotelGalleryDotsSingle"></div>
        </div>
        <div class="hotelGalleryBtns">
          <button class="rightGalBtn">
            <i class="fa fa-chevron-right"></i>
          </button>
          <button class="leftGalBtn">
            <i class="fa fa-chevron-left"></i>
          </button>
        </div>
      </div>
    </div>
    <div class="comments">
      <span class="emkanatTitle">نظرات</span>
      <div class="commentCont">
        <div class="singleComment">
          <div class="topComment">
            <div class="commentHeader">
              <img class="userImg" src="./images/user.png" alt="" />
              <div class="userInf">
                <span class="userName">AliHoush</span>
                <span class="userRoom">دو تخته کلاس A</span>
              </div>
            </div>
            <div class="userStars">
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/gstar.png" alt="" />
            </div>
          </div>
          <div class="mainComment">
            <span class="mainComTxt"
              >در کل هتل خوب وبا کلاسی بود.فقط اگر امکانش هست.مبلمان لابی رو
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدمات ف
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدمات
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدماتقط
              صداخیابان ماشین و موتور زیاده</span
            >
          </div>
          <div class="commentBtn">
            <button class="commentAllBtn">بیشتر</button>
          </div>
        </div>
        <div class="singleComment">
          <div class="topComment">
            <div class="commentHeader">
              <img class="userImg" src="./images/user.png" alt="" />
              <div class="userInf">
                <span class="userName">AliHoush</span>
                <span class="userRoom">دو تخته کلاس A</span>
              </div>
            </div>
            <div class="userStars">
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/gstar.png" alt="" />
            </div>
          </div>
          <div class="mainComment">
            <span class="mainComTxt"
              >در کل هتل خوب وبا کلاسی بود.فقط اگر امکانش هست.مبلمان لابی رو
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدمات ف
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدمات
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدماتقط
              صداخیابان ماشین و موتور زیاده</span
            >
          </div>
          <div class="commentBtn">
            <button class="commentAllBtn">بیشتر</button>
          </div>
        </div>
        <div class="singleComment">
          <div class="topComment">
            <div class="commentHeader">
              <img class="userImg" src="./images/user.png" alt="" />
              <div class="userInf">
                <span class="userName">AliHoush</span>
                <span class="userRoom">دو تخته کلاس A</span>
              </div>
            </div>
            <div class="userStars">
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/gstar.png" alt="" />
            </div>
          </div>
          <div class="mainComment">
            <span class="mainComTxt"
              >در کل هتل خوب وبا کلاسی بود.فقط اگر امکانش هست.مبلمان لابی رو
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدمات ف
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدمات
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدماتقط
              صداخیابان ماشین و موتور زیاده</span
            >
          </div>
          <div class="commentBtn">
            <button class="commentAllBtn">بیشتر</button>
          </div>
        </div>
        <div class="singleComment">
          <div class="topComment">
            <div class="commentHeader">
              <img class="userImg" src="./images/user.png" alt="" />
              <div class="userInf">
                <span class="userName">AliHoush</span>
                <span class="userRoom">دو تخته کلاس A</span>
              </div>
            </div>
            <div class="userStars">
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/star.png" alt="" />
              <img src="./images/gstar.png" alt="" />
            </div>
          </div>
          <div class="mainComment">
            <span class="mainComTxt"
              >در کل هتل خوب وبا کلاسی بود.فقط اگر امکانش هست.مبلمان لابی رو
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدمات ف
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدمات
              جدید بزارن یه مقدار قدیمی شده رفتار پرسنل مخصوصا بچه های خدماتقط
              صداخیابان ماشین و موتور زیاده</span
            >
          </div>
          <div class="commentBtn">
            <button class="commentAllBtn">بیشتر</button>
          </div>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
<asp:Content ID="Content_js" ContentPlaceHolderID="CPH_js" runat="Server">
</asp:Content>

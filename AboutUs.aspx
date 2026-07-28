<%@ Page Title="" Language="C#" MasterPageFile="~/Nrp_m_o.master"
AutoEventWireup="true" CodeFile="AboutUs.aspx.cs" Inherits="AboutUs" %>

<asp:Content ID="Content_head" ContentPlaceHolderID="head" runat="Server">
  <link rel="stylesheet" href="./style/about.css" />
</asp:Content>
<asp:Content ID="Content_body" ContentPlaceHolderID="CPH_Body" runat="Server">
  <div class="mainContaner" style="margin-top: 45px">
    <section class="aboutContaner" style="margin-top: 50px">
      <div class="aboutTxt">
        <h2 class="aboutTitle">درباره ما</h2>
        <p class="aboutSub">
          ما یک پلتفرم رزرو آنلاین هتل و برگزارکننده تورهای مسافرتی هستیم که
          تلاش می‌کنیم برنامه‌ریزی سفر را برای شما سریع، شفاف و مطمئن کنیم. در
          بخش هتل‌ها می‌توانید اقامتگاه‌های مختلف را مقایسه کنید و با چند کلیک
          رزرو انجام دهید؛ در بخش تورها هم تورهای داخلی و خارجی را با جزئیات
          کامل مشاهده و انتخاب کنید.
        </p>

        <div class="aboutBullets">
          <div class="aboutBullet">
            <i class="fa fa-check-circle"></i
            ><span>رزرو هتل با جزئیات و قیمت شفاف</span>
          </div>
          <div class="aboutBullet">
            <i class="fa fa-check-circle"></i
            ><span>برگزاری تورهای برنامه‌ریزی‌شده و قابل سفارشی‌سازی</span>
          </div>
          <div class="aboutBullet">
            <i class="fa fa-check-circle"></i
            ><span>پشتیبانی در تمام مراحل قبل و بعد از سفر</span>
          </div>
        </div>

        <div class="aboutBtns">
          <a class="aboutBtn primary" href="./hotels.html"
            >مشاهده هتل‌ها <i class="fa fa-hotel"></i
          ></a>
          <a class="aboutBtn outline" href="./tours.html"
            >مشاهده تورها <i class="fa fa-map"></i
          ></a>
        </div>
      </div>

      <img
        class="aboutImg"
        src="./images/aboutSec.jpg"
        alt="about placeholder"
      />
    </section>

    <section class="aboutStats">
      <h3 class="statsTitle">چرا به ما اعتماد می‌کنند؟</h3>
      <p class="statsSub">
        تمرکز ما روی تجربه‌ی ساده، اطلاعات دقیق و همراهی تا پایان سفر است.
      </p>

      <div class="statsGrid">
        <div class="statCard">
          <i class="far fa-building"></i>
          <div class="statNum">+1200</div>
          <div class="statLabel">هتل و اقامتگاه</div>
        </div>

        <div class="statCard">
          <i class="far fa-calendar-alt"></i>
          <div class="statNum">+340</div>
          <div class="statLabel">تور فعال</div>
        </div>

        <div class="statCard">
          <i class="far fa-smile-beam"></i>
          <div class="statNum">98%</div>
          <div class="statLabel">رضایت مشتریان</div>
        </div>

        <div class="statCard">
          <i class="fa fa-headset"></i>
          <div class="statNum">24/7</div>
          <div class="statLabel">پشتیبانی</div>
        </div>
      </div>
    </section>

    <section class="whyNegin">
      <h2 class="whyTitle">چرا ما را انتخاب کنید؟</h2>
      <p class="whySub">
        ما با ترکیب فناوری و تیم سفر، تلاش می‌کنیم رزرو و برنامه‌ریزی سفر برای
        شما بدون دردسر و قابل اعتماد باشد.
      </p>

      <div class="whyUsMain">
        <img src="./images/aboutPay.jpg" alt="why placeholder 1" />
        <img src="./images/aboutSea.jpg" alt="why placeholder 2" />
        <img src="./images/aboutTou.jpg" alt="why placeholder 3" />
      </div>

      <div class="whyPoints">
        <div class="whyPoint">
          <i class="fa fa-shield-alt"></i>
          <div>
            <h4>پرداخت مطمئن</h4>
            <p>فرآیند پرداخت امن و شفاف با ارائه جزئیات کامل رزرو.</p>
          </div>
        </div>

        <div class="whyPoint">
          <i class="fa fa-search"></i>
          <div>
            <h4>جستجوی سریع و دقیق</h4>
            <p>
              فیلترهای کاربردی برای پیدا کردن بهترین گزینه مطابق بودجه و سلیقه.
            </p>
          </div>
        </div>

        <div class="whyPoint">
          <i class="fa fa-suitcase-rolling"></i>
          <div>
            <h4>تورهای استاندارد</h4>
            <p>
              برنامه‌ریزی منظم، اطلاعات کامل مسیر و هماهنگی مرحله‌به‌مرحله سفر.
            </p>
          </div>
        </div>
      </div>
    </section>

    <section class="faqSection" style="margin-top: 150px">
      <h2 class="faqTitle">سوالات متداول</h2>

      <div class="faqWrap">
        <div class="faqItem">
          <button class="faqQ" type="button">
            <span>چطور می‌توانم هتل را آنلاین رزرو کنم؟</span>
            <i class="fa fa-chevron-down"></i>
          </button>
          <div class="faqA">
            <p>
              وارد صفحه هتل‌ها شوید، شهر و تاریخ را انتخاب کنید، گزینه‌ها را
              مقایسه کنید و پس از تکمیل اطلاعات مسافر، پرداخت را انجام دهید.
            </p>
          </div>
        </div>

        <div class="faqItem">
          <button class="faqQ" type="button">
            <span>برای تورها امکان سفارشی‌سازی وجود دارد؟</span>
            <i class="fa fa-chevron-down"></i>
          </button>
          <div class="faqA">
            <p>
              بله. برای برخی تورها امکان تغییر تاریخ، نوع اقامت و خدمات اضافه
              وجود دارد. جزئیات هر تور داخل همان صفحه مشخص شده است.
            </p>
          </div>
        </div>

        <div class="faqItem">
          <button class="faqQ" type="button">
            <span>پشتیبانی چه زمانی پاسخگو است؟</span>
            <i class="fa fa-chevron-down"></i>
          </button>
          <div class="faqA">
            <p>
              تیم پشتیبانی به صورت ۲۴ ساعته پاسخگوست و در مراحل رزرو، پرداخت و
              هماهنگی سفر همراه شماست.
            </p>
          </div>
        </div>
      </div>

      <div class="faqCta">
        <div class="faqCtaBg"></div>

        <div class="faqCtaInner">
          <div class="faqCtaText">
            <h3 class="faqCtaTitle">آماده‌ای سفر بعدی‌تو شروع کنی؟</h3>
            <p class="faqCtaSub">
              تورها رو ببین، مقایسه کن و برنامه‌ریزی سفر رو سریع و مطمئن انجام
              بده.
            </p>
          </div>

          <a class="faqCtaBtn" href="./tours.html"
            >شروع برنامه‌ریزی سفر
            <i class="fa fa-arrow-left"></i>
          </a>
        </div>
      </div>
    </section>
  </div>
</asp:Content>
<asp:Content ID="Content_js" ContentPlaceHolderID="CPH_js" runat="Server">
  <script>
    $(".faqQ").on("click", function () {
      const parent = $(this).closest(".faqItem");
      parent.toggleClass("open");
      parent.find(".faqA").stop(true, true).slideToggle(180);
      parent
        .siblings(".faqItem")
        .removeClass("open")
        .find(".faqA")
        .slideUp(180);
    });
  </script>
</asp:Content>

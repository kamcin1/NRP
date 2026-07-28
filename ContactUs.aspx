<%@ Page Title="" Language="C#" MasterPageFile="~/Nrp_m_o.master"
AutoEventWireup="true" CodeFile="ContactUs.aspx.cs" Inherits="ContactUs" %>

<asp:Content ID="Content_head" ContentPlaceHolderID="head" runat="Server">
  <link rel="stylesheet" href="./style/contactUs.css" />
</asp:Content>
<asp:Content ID="Content_body" ContentPlaceHolderID="CPH_Body" runat="Server">
  <div class="mainContaner">
    <section class="contactSection contactQuick">
      <div class="contactHead">
        <h2 class="contactTitle">راه‌های ارتباطی</h2>
        <p class="contactSub">
          برای رزرو هتل، سوال درباره تورها یا پیگیری سفارش، از روش‌های زیر با ما
          در ارتباط باشید.
        </p>
      </div>

      <div class="contactCards">
        <div class="contactCard" data-copy="+98 21 1234 5678">
          <div class="ccIcon"><i class="fa fa-phone-alt"></i></div>
          <div class="ccBody">
            <h3>تلفن پشتیبانی</h3>
            <p class="ccValue">+98 21 1234 5678</p>
            <button class="ccBtn" type="button">کپی شماره</button>
          </div>
        </div>

        <div class="contactCard" data-copy="support@example.com">
          <div class="ccIcon"><i class="fa fa-envelope"></i></div>
          <div class="ccBody">
            <h3>ایمیل</h3>
            <p class="ccValue">support@example.com</p>
            <button class="ccBtn" type="button">کپی ایمیل</button>
          </div>
        </div>

        <div class="contactCard">
          <div class="ccIcon"><i class="fa fa-map-pin"></i></div>
          <div class="ccBody">
            <h3>آدرس دفتر</h3>
            <p class="ccValue">تهران، خیابان نمونه، پلاک ۱۲، واحد ۳</p>
            <a class="ccLink" href="#map">مشاهده موقعیت</a>
          </div>
        </div>

        <div class="contactCard">
          <div class="ccIcon"><i class="fa fa-clock"></i></div>
          <div class="ccBody">
            <h3>ساعت پاسخگویی</h3>
            <p class="ccValue">همه‌روزه ۹ تا ۲۲</p>
            <p class="ccHint">
              در روزهای شلوغ سفر، پاسخگویی سریع‌تر انجام می‌شود.
            </p>
          </div>
        </div>
      </div>
    </section>

    <section class="contactSection contactFormSec">
      <div class="contactGrid">
        <div class="contactFormBox">
          <h3 class="boxTitle">ارسال پیام</h3>
          <p class="boxSub">
            پیام خود را ارسال کنید؛ کارشناسان ما در اولین فرصت پاسخ می‌دهند.
          </p>

          <form id="contactForm" class="contactForm">
            <div class="contactRow">
              <div class="contactField">
                <label for="fullName">نام و نام خانوادگی</label>
                <input
                  id="fullName"
                  class="contactInput"
                  type="text"
                  placeholder="مثال: علی حسینی"
                />
              </div>
              <div class="contactField">
                <label for="phone">شماره تماس</label>
                <input
                  id="phone"
                  class="contactInput"
                  type="tel"
                  placeholder="مثال: 0912xxxxxxx"
                />
              </div>
            </div>

            <div class="contactRow">
              <div class="contactField">
                <label for="subject">موضوع</label>
                <select id="subject" class="contactInput">
                  <option value="hotel">رزرو هتل</option>
                  <option value="tour">تور مسافرتی</option>
                  <option value="support">پشتیبانی/پیگیری</option>
                  <option value="other">سایر</option>
                </select>
              </div>
              <div class="contactField">
                <label for="email">ایمیل</label>
                <input
                  id="email"
                  class="contactInput"
                  type="email"
                  placeholder="example@email.com"
                />
              </div>
            </div>

            <div class="contactField">
              <label for="message">متن پیام</label>
              <textarea
                id="message"
                class="contactTextarea"
                rows="5"
                placeholder="جزئیات درخواست یا سوال خود را بنویسید..."
              ></textarea>
            </div>

            <div class="contactActions">
              <button class="contactSubmit" type="submit">
                ارسال پیام
                <i class="fa fa-check"></i>
              </button>

              <span class="contactNote"
                >با ارسال پیام، قوانین حریم خصوصی و پیگیری درخواست را می‌پذیرید.
              </span>
            </div>
          </form>
        </div>

        <div class="contactSide">
          <div class="sideCard">
            <h3 class="boxTitle">راهنمای سریع</h3>
            <ul class="sideList">
              <li>
                <i class="fa fa-check"></i>برای پیگیری سفارش، کد رزرو را داخل
                پیام بنویسید.
              </li>
              <li>
                <i class="fa fa-check"></i>برای تورها، تاریخ سفر و تعداد نفرات
                را مشخص کنید.
              </li>
              <li>
                <i class="fa fa-check"></i>برای هتل، شهر و تاریخ ورود/خروج را
                ذکر کنید.
              </li>
            </ul>
          </div>

          <div class="sideCard sideImage">
            <img src="./images/poshti.jpg" alt="support placeholder" />
            <div class="sideBadge">
              <i class="fa fa-headphones"></i>
              <span>پشتیبانی همراه سفر</span>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="contactSection supportTrackSec">
      <div class="contactHead">
        <h2 class="contactTitle">پشتیبانی و پیگیری سفارش</h2>
        <p class="contactSub">
          اگر قبلاً رزرو هتل یا تور ثبت کرده‌اید، از این بخش برای پیگیری سریع
          وضعیت درخواست استفاده کنید. همچنین می‌توانید نوع مشکل را مشخص کنید تا
          پیام شما دقیق‌تر به تیم مربوطه برسد.
        </p>
      </div>

      <div class="supportGrid">
        <div class="supportCard">
          <h3 class="boxTitle">پیگیری با کد رزرو</h3>
          <p class="boxSub">
            کد رزرو و شماره تماس را وارد کنید تا وضعیت سفارش به صورت نمایشی
            نمایش داده شود.
          </p>

          <form id="trackForm" class="trackForm">
            <div class="contactRow">
              <div class="contactField">
                <label for="trackCode">کد رزرو</label>
                <input
                  id="trackCode"
                  class="contactInput"
                  type="text"
                  placeholder="مثال: HTL-45821"
                />
              </div>

              <div class="contactField">
                <label for="trackPhone">شماره تماس</label>
                <input
                  id="trackPhone"
                  class="contactInput"
                  type="tel"
                  placeholder="مثال: 0912xxxxxxx"
                />
              </div>
            </div>

            <button class="trackBtn" type="submit">
              پیگیری سفارش
              <i class="fa fa-search"></i>
            </button>

            <div class="trackResult" id="trackResult">
              <div class="trackLine">
                <span class="trackKey">وضعیت:</span>
                <span class="trackVal" id="trackStatus">—</span>
              </div>
              <div class="trackLine">
                <span class="trackKey">نوع سفارش:</span>
                <span class="trackVal" id="trackType">—</span>
              </div>
              <div class="trackLine">
                <span class="trackKey">آخرین بروزرسانی:</span>
                <span class="trackVal" id="trackUpdated">—</span>
              </div>
            </div>
          </form>
        </div>

        <div class="supportCard">
          <h3 class="boxTitle">موضوع درخواست</h3>
          <p class="boxSub">
            موضوع را انتخاب کنید تا سریع‌تر راهنمایی شوید. (نمایشی)
          </p>

          <div class="topicGrid">
            <button class="topicBtn" type="button" data-topic="پرداخت و تراکنش">
              <i class="fa fa-credit-card"></i>
              <span>پرداخت و تراکنش</span>
            </button>

            <button class="topicBtn" type="button" data-topic="تغییر تاریخ">
              <i class="fa fa-calendar"></i>
              <span>تغییر تاریخ</span>
            </button>

            <button class="topicBtn" type="button" data-topic="مشکل در رزرو">
              <i class="fa fa-bug"></i>
              <span>مشکل در رزرو</span>
            </button>

            <button class="topicBtn" type="button" data-topic="کنسلی و استرداد">
              <i class="fa fa-money-bill"></i>
              <span>کنسلی و استرداد</span>
            </button>

            <button
              class="topicBtn"
              type="button"
              data-topic="پیشنهاد و انتقاد"
            >
              <i class="fa fa-file"></i>
              <span>پیشنهاد و انتقاد</span>
            </button>

            <button class="topicBtn" type="button" data-topic="سایر">
              <i class="fa fa-info-circle"></i>
              <span>سایر</span>
            </button>
          </div>

          <div class="topicInfo" id="topicInfo">
            <div class="topicInfoHead">
              <i class="fa fa-info-circle"></i>
              <span>موضوع انتخاب شده:</span>
            </div>
            <div class="topicInfoValue" id="topicInfoValue">—</div>

            <div class="topicHint">
              برای ثبت دقیق‌تر، همین موضوع را داخل فرم «ارسال پیام» هم انتخاب
              کنید.
            </div>
          </div>

          <div class="supportImage">
            <img src="./images/travelHelp.jpg" alt="support placeholder" />
          </div>
        </div>
      </div>
    </section>

    <div class="contactToast" id="contactToast">پیام شما ثبت شد.</div>
  </div>
  <script>
    $(".contactCard .ccBtn").on("click", function () {
      const val = $(this).closest(".contactCard").attr("data-copy");
      if (!val) return;

      navigator.clipboard.writeText(val).then(() => {
        showToast("کپی شد: " + val);
      });
    });

    $("#contactForm").on("submit", function (e) {
      e.preventDefault();
      showToast("پیام شما با موفقیت ثبت شد. به‌زودی تماس می‌گیریم.");
      this.reset();
    });

    function showToast(text) {
      const $t = $("#contactToast");
      $t.text(text).addClass("show");
      clearTimeout(window.__toastTimer);
      window.__toastTimer = setTimeout(() => $t.removeClass("show"), 2200);
    }

    $("#trackForm").on("submit", function (e) {
      e.preventDefault();

      const code = ($("#trackCode").val() || "").trim();
      const phone = ($("#trackPhone").val() || "").trim();

      if (!code || !phone) {
        $("#trackStatus").text("لطفاً کد رزرو و شماره تماس را وارد کنید");
        $("#trackType").text("—");
        $("#trackUpdated").text("—");
        $("#trackResult").stop(true, true).slideDown(180);
        return;
      }

      const statuses = [
        "در حال بررسی",
        "تأیید شده",
        "در انتظار پرداخت",
        "در حال هماهنگی",
      ];
      const types = ["رزرو هتل", "تور مسافرتی"];

      $("#trackStatus").text(
        statuses[Math.floor(Math.random() * statuses.length)]
      );
      $("#trackType").text(types[Math.floor(Math.random() * types.length)]);
      $("#trackUpdated").text("چند دقیقه پیش");
      $("#trackResult").stop(true, true).slideDown(180);
    });

    $(".topicBtn").on("click", function () {
      $(".topicBtn").removeClass("active");
      $(this).addClass("active");

      const topic = $(this).attr("data-topic");
      $("#topicInfoValue").text(topic);
    });
  </script>
</asp:Content>
<asp:Content ID="Content_js" ContentPlaceHolderID="CPH_js" runat="Server">
</asp:Content>

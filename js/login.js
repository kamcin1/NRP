$(function () {
  const $overlay = $("#authOverlay");
  const $card = $("#authCard");
  const $track = $("#stepTrack");
  const $dots = $("#stepDots").find(".step-dot");

  // Order matters — index is used to drive the track transform.
  const STEPS = ["phone", "otp", "register"];
  let currentIndex = 0;
  let currentPhone = "";

  /* ============================================================
     Open / close
  ============================================================= */
  function openAuth() {
    $overlay.addClass("is-open").attr("aria-hidden", "false");
    resetToPhoneStep();
  }

  function closeAuth() {
    $overlay.removeClass("is-open").attr("aria-hidden", "true");
    stopResendTimer();
  }

  $(".loginBTN").on("click", openAuth);
  $overlay.on("click", ".auth-close", closeAuth);
  $overlay.on("click", function (e) {
    if (e.target === this) closeAuth();
  });
  $(document).on("keydown", function (e) {
    if (e.key === "Escape" && $overlay.hasClass("is-open")) closeAuth();
  });

  /* ============================================================
     Step navigation
  ============================================================= */
  function goToStep(stepName) {
    const index = STEPS.indexOf(stepName);
    if (index === -1) return;
    currentIndex = index;

    // Only the target step ever gets "is-active" — every other
    // step is display:none, so there's never more than one visible.
    $track.find(".step-slide").each(function () {
      $(this).toggleClass("is-active", $(this).data("step") === stepName);
    });

    $dots.each(function () {
      $(this).toggleClass("is-active", Number($(this).data("step-dot")) === index);
    });

    // move focus to the first field of the new step for a11y
    $track
      .find('[data-step="' + stepName + '"]')
      .find("input:not([readonly])")
      .first()
      .trigger("focus");
  }

  $overlay.on("click", ".step-back", function () {
    goToStep($(this).data("back"));
  });

  function resetToPhoneStep() {
    currentIndex = 0;
    currentPhone = "";
    $track.find(".step-slide").removeClass("is-active").filter('[data-step="phone"]').addClass("is-active");
    $dots.removeClass("is-active").filter('[data-step-dot="0"]').addClass("is-active");
    clearErrors($("#phoneForm"));
    clearErrors($("#otpForm"));
    clearErrors($("#registerForm"));
    $("#phoneForm")[0].reset();
    $("#otpForm")[0].reset();
    $("#registerForm")[0].reset();
    stopResendTimer();
  }

  /* ============================================================
     STEP 1 — phone number
  ============================================================= */
  const $phoneForm = $("#phoneForm");
  const $phoneSubmitBtn = $("#phoneSubmitBtn");

  $phoneForm.on("submit", function (e) {
    e.preventDefault();
    clearErrors($phoneForm);

    const phone = $("#phoneInput").val().trim();

    if (!/^09\d{9}$/.test(phone)) {
      showError("phoneInput", "شماره موبایل صحیح نیست");
      return;
    }

    currentPhone = phone;
    setLoading($phoneSubmitBtn, true);
    handlePhoneChecked(true)
  });

  // Called once you know whether the phone is already registered.
  // isRegistered = true  -> existing user, send OTP, go verify it
  // isRegistered = false -> new user, collect their info first
  function handlePhoneChecked(isRegistered) {
    setLoading($phoneSubmitBtn, false);
    $("#otpPhoneEcho").text(currentPhone);
    $("#regPhone").val(currentPhone);

    if (isRegistered) {
      goToStep("otp");
      startResendTimer();
      // TODO: trigger sending the OTP here if not already sent by the check call.
    } else {
      goToStep("register");
    }
  }

  /* ============================================================
     STEP 2 — OTP
  ============================================================= */
  const $otpForm = $("#otpForm");
  const $otpSubmitBtn = $("#otpSubmitBtn");
  const $resendBtn = $("#resendOtpBtn");
  const $resendTimer = $("#resendTimer");
  let resendInterval = null;

  $("#otpInput").on("input", function () {
    this.value = this.value.replace(/\D/g, "").slice(0, 5);
  });

  $otpForm.on("submit", function (e) {
    e.preventDefault();
    clearErrors($otpForm);

    const otp = $("#otpInput").val().trim();

    if (otp.length < 4) {
      showError("otpInput", "کد تایید را کامل وارد کنید");
      return;
    }

    setLoading($otpSubmitBtn, true);

    // ------------------------------------------------------------
    // TODO: OTP verification call.
    // ------------------------------------------------------------
  });

  $resendBtn.on("click", function () {
    if ($(this).is(":disabled")) return;

    // ------------------------------------------------------------
    // TODO: trigger resending the OTP to currentPhone here.
    // ------------------------------------------------------------

    startResendTimer();
  });

  function startResendTimer() {
    stopResendTimer();
    let secondsLeft = 90;
    $resendBtn.prop("disabled", true);
    updateResendLabel(secondsLeft);

    resendInterval = setInterval(function () {
      secondsLeft -= 1;
      updateResendLabel(secondsLeft);
      if (secondsLeft <= 0) {
        stopResendTimer();
        $resendBtn.prop("disabled", false);
        $resendTimer.text("");
      }
    }, 1000);
  }

  function stopResendTimer() {
    if (resendInterval) {
      clearInterval(resendInterval);
      resendInterval = null;
    }
  }

  function updateResendLabel(seconds) {
    const m = String(Math.floor(seconds / 60)).padStart(2, "0");
    const s = String(seconds % 60).padStart(2, "0");
    $resendTimer.text("(" + m + ":" + s + ")");
  }

  /* ============================================================
     STEP 3 — complete registration
  ============================================================= */
  const $registerForm = $("#registerForm");
  const $registerSubmitBtn = $("#registerSubmitBtn");

  $registerForm.on("submit", function (e) {
    e.preventDefault();
    clearErrors($registerForm);

    const fullname = $("#regFullname").val().trim();
    const email = $("#regEmail").val().trim();
    let hasError = false;

    if (fullname.length < 3) {
      showError("regFullname", "نام و نام خانوادگی را کامل وارد کنید");
      hasError = true;
    }
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
      showError("regEmail", "ایمیل صحیح نیست");
      hasError = true;
    }
    if (hasError) return;

    setLoading($registerSubmitBtn, true);

    // ------------------------------------------------------------
    // TODO: real registration call, then move on
    // to OTP so the phone number gets verified before login.
    // ------------------------------------------------------------
  });

  /* ============================================================
     Shared helpers
  ============================================================= */
  function handleLoginSuccess() {
    closeAuth();
  }

  function setLoading($btn, isLoading) {
    $btn.prop("disabled", isLoading).toggleClass("is-loading", isLoading);
  }

  function showError(id, msg) {
    $("#" + id).addClass("is-invalid");
    $overlay.find('[data-error-for="' + id + '"]').text(msg);
  }

  function clearErrors($form) {
    $form.find("input").removeClass("is-invalid");
    $form.find(".field-error").text("");
  }
});
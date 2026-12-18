function includeHTML(path, target) {
    var z, i, elmnt, file, xhttp;
    /*loop through a collection of all HTML elements:*/
    //  z = document.getElementsByTagName("*");
    target = document.getElementById(target);
    // for (i = 0; i < z.length; i++) {
    //elmnt = target;
    /*search for elements with a certain atrribute:*/
    // file = elmnt.getAttribute(path);
    // if (file) {
    file = path;
    /*make an HTTP request using the attribute value as the file name:*/
    xhttp = new XMLHttpRequest();
    xhttp.onreadystatechange = function () {
        if (this.readyState == 4) {
            if (this.status == 200) {
                $(target).html(this.responseText);
                localStorage.setItem("reportFile", this.responseText);
                ini_report();
            }
            if (this.status == 404) {
                console.log("Critical error " + elmnt.innerHTML);
                //elmnt.innerHTML = "Page not found.";
            }
            /*remove the attribute, and call this function once more:*/
            //   target.removeAttribute("w3-include-html");
            // includeHTML();
        }
    }
    xhttp.open("GET", file, true);
    xhttp.send();
    /*exit the function:*/
    return;
    // }
    // }
};

/* =============================================================================
   login-validation.js
   Handles client-side validation + password eye toggle for NICO_LoginPage.aspx
   ============================================================================= */
"use strict";

(function () {

    /* -------------------------------------------------------------------------
       RESOLVE ASPNET IDs (handles master-page ID mangling)
    ------------------------------------------------------------------------- */
    function byId(suffix) {
        var el = document.getElementById(suffix);
        if (el) return el;
        var all = document.querySelectorAll("[id$='_" + suffix + "'],[id='" + suffix + "']");
        return all.length ? all[0] : null;
    }

    /* -------------------------------------------------------------------------
       ERROR / SUCCESS HELPERS
    ------------------------------------------------------------------------- */
    function fieldWrap(el) {
        return el.closest(".form-group, .form-holder, .input-wrap") || el.parentNode;
    }

    function setError(el, msg) {
        if (!el) return;
        el.classList.remove("lv-valid");
        el.classList.add("lv-invalid");
        var wrap = fieldWrap(el);
        var old = wrap.querySelector(".lv-msg");
        if (old) old.remove();
        var span = document.createElement("span");
        span.className = "lv-msg lv-msg-error";
        span.setAttribute("role", "alert");
        span.textContent = msg;
        wrap.appendChild(span);
    }

    function setValid(el) {
        if (!el) return;
        el.classList.remove("lv-invalid");
        el.classList.add("lv-valid");
        var wrap = fieldWrap(el);
        var old = wrap.querySelector(".lv-msg");
        if (old) old.remove();
    }

    function clearState(el) {
        if (!el) return;
        el.classList.remove("lv-invalid", "lv-valid");
        var wrap = fieldWrap(el);
        var old = wrap.querySelector(".lv-msg");
        if (old) old.remove();
    }

    /* -------------------------------------------------------------------------
       INJECT STYLES
    ------------------------------------------------------------------------- */
    var css = `
    .lv-invalid {
      border: 1.5px solid #e53935 !important;
      border-radius: 4px !important;
      background-color: #fff8f8 !important;
      outline: none !important;
    }
    .lv-valid {
      border: 1.5px solid #43a047 !important;
      border-radius: 4px !important;
      background-color: #f6fff6 !important;
      outline: none !important;
    }
    .lv-msg-error {
      display: block;
      margin-top: 4px;
      padding: 3px 9px;
      font-size: 11.5px;
      color: #fff;
      background: #e53935;
      border-radius: 3px;
      animation: lvFadeIn 0.15s ease;
      position: relative;
    }
    .lv-msg-error::before {
      content: '';
      position: absolute;
      top: -5px; left: 10px;
      border: 5px solid transparent;
      border-bottom-color: #e53935;
      border-top: none;
    }
    @keyframes lvFadeIn {
      from { opacity: 0; transform: translateY(-3px); }
      to   { opacity: 1; transform: translateY(0); }
    }
    @keyframes lvShake {
      0%,100% { transform: translateX(0); }
      20%     { transform: translateX(-5px); }
      40%     { transform: translateX(5px); }
      60%     { transform: translateX(-3px); }
      80%     { transform: translateX(3px); }
    }
    .lv-shake { animation: lvShake 0.35s ease; }

    /* Eye toggle wrapper */
    .lv-pw-wrap {
      position: relative;
      display: block;
      margin-bottom: 0;
    }
    .lv-pw-wrap input {
      width: 100% !important;
      padding-right: 44px !important;
      box-sizing: border-box;
    }
    .lv-eye-btn {
      position: absolute;
      right: 12px;
      top: 50%;
      transform: translateY(-50%);
      background: none;
      border: none;
      cursor: pointer;
      padding: 0;
      color: #999;
      z-index: 5;
      display: flex;
      align-items: center;
      line-height: 1;
    }
    .lv-eye-btn:focus { outline: none; }
    .lv-eye-btn svg   { width: 18px; height: 18px; display: block; }
    .lv-eye-btn:hover { color: #CC5500; }

    /* OTP field eye toggle */
    .lv-otp-wrap {
      position: relative;
      display: block;
    }
    .lv-otp-wrap input { padding-right: 44px !important; width: 100% !important; }
  `;
    var styleEl = document.createElement("style");
    styleEl.textContent = css;
    document.head.appendChild(styleEl);

    /* -------------------------------------------------------------------------
       SVG EYE ICONS
    ------------------------------------------------------------------------- */
    var EYE_OPEN = `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
      stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
    <circle cx="12" cy="12" r="3"/>
  </svg>`;

    var EYE_CLOSED = `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
      stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
    <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8
             a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4
             c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07
             a3 3 0 1 1-4.24-4.24"/>
    <line x1="1" y1="1" x2="23" y2="23"/>
  </svg>`;

    /* -------------------------------------------------------------------------
       EYE TOGGLE — wraps any password input
    ------------------------------------------------------------------------- */
    function addEyeToggle(inputEl, wrapClass) {
        if (!inputEl) return;
        wrapClass = wrapClass || "lv-pw-wrap";
        if (inputEl.parentNode.classList.contains(wrapClass)) return; /* already wrapped */

        var wrap = document.createElement("div");
        wrap.className = wrapClass;

        inputEl.parentNode.insertBefore(wrap, inputEl);
        wrap.appendChild(inputEl);

        var btn = document.createElement("button");
        btn.type = "button";
        btn.className = "lv-eye-btn";
        btn.setAttribute("aria-label", "Toggle password visibility");
        btn.innerHTML = EYE_CLOSED;
        wrap.appendChild(btn);

        var visible = false;
        btn.addEventListener("click", function () {
            visible = !visible;
            inputEl.type = visible ? "text" : "password";
            btn.innerHTML = visible ? EYE_OPEN : EYE_CLOSED;
            btn.style.color = visible ? "#CC5500" : "#999";
            inputEl.focus();
        });
    }

    /* -------------------------------------------------------------------------
       VALIDATORS
    ------------------------------------------------------------------------- */
    function vEmail(el) {
        if (!el) return true;
        var v = el.value.trim();
        if (v === "") {
            setError(el, "Email address is required.");
            return false;
        }
        if (!/^[\w.\-+]+@[\w\-]+(\.[a-zA-Z]{2,})+$/.test(v)) {
            setError(el, "Enter a valid email (e.g. name@example.com).");
            return false;
        }
        setValid(el);
        return true;
    }

    function vPassword(el) {
        if (!el) return true;
        if (el.value === "") {
            setError(el, "Password is required.");
            return false;
        }
        setValid(el);
        return true;
    }

    function vOTP(el) {
        if (!el) return true;
        var v = el.value.trim();
        if (v === "") {
            setError(el, "One-Time Password cannot be empty.");
            return false;
        }
        if (!/^\d{4,8}$/.test(v)) {
            setError(el, "OTP must be 4–8 digits.");
            return false;
        }
        setValid(el);
        return true;
    }

    function shake(el) {
        if (!el) return;
        el.classList.remove("lv-shake");
        void el.offsetWidth;
        el.classList.add("lv-shake");
        el.addEventListener("animationend", function () { el.classList.remove("lv-shake"); }, { once: true });
    }

    /* -------------------------------------------------------------------------
       MAIN INIT
    ------------------------------------------------------------------------- */
    document.addEventListener("DOMContentLoaded", function () {

        var elEmail = byId("txtEmail");
        var elPW = byId("txtPassword");
        var elOTP = byId("txtOTP");
        var elMsg = byId("lblMessagee");

        /* Add eye toggle to password field */
        addEyeToggle(elPW, "lv-pw-wrap");
        /* Re-resolve after DOM change */
        elPW = byId("txtPassword");

        /* Add eye toggle to OTP field too (helps verify digits typed) */
        addEyeToggle(elOTP, "lv-otp-wrap");
        elOTP = byId("txtOTP");

        /* ------------------------------------------------------------------
           REAL-TIME VALIDATION
        ------------------------------------------------------------------ */
        if (elEmail) {
            elEmail.addEventListener("blur", function () { vEmail(elEmail); });
            elEmail.addEventListener("input", function () {
                if (elEmail.classList.contains("lv-invalid")) vEmail(elEmail);
            });
        }

        if (elPW) {
            elPW.addEventListener("blur", function () { vPassword(elPW); });
            elPW.addEventListener("input", function () {
                if (elPW.classList.contains("lv-invalid")) vPassword(elPW);
            });
        }

        if (elOTP) {
            elOTP.addEventListener("blur", function () { vOTP(elOTP); });
            elOTP.addEventListener("input", function () {
                if (elOTP.classList.contains("lv-invalid")) vOTP(elOTP);
            });
        }

        /* ------------------------------------------------------------------
           INTERCEPT .sendInfo (Login button) BEFORE Login.js fires
           We validate first; if invalid we stop here. If valid, Login.js
           proceeds with its AJAX call normally.
        ------------------------------------------------------------------ */
        document.addEventListener("click", function (e) {
            var t = e.target;
            var isLogin = t && (
                t.classList.contains("sendInfo") ||
                (t.closest && t.closest(".sendInfo"))
            );
            if (!isLogin) return;

            var okEmail = vEmail(elEmail);
            var okPW = vPassword(elPW);

            if (!okEmail || !okPW) {
                e.preventDefault();
                e.stopImmediatePropagation();

                var first = document.querySelector(".lv-invalid");
                if (first) {
                    shake(first);
                    first.focus();
                }

                /* Show error in the ASP.NET label too */
                if (elMsg) elMsg.textContent = "Please fix the errors above.";
            }
        }, true /* capture — runs before Login.js jQuery handler */);

        /* ------------------------------------------------------------------
           INTERCEPT .sendOTP (OTP submit) — validate OTP field first
        ------------------------------------------------------------------ */
        document.addEventListener("click", function (e) {
            var t = e.target;
            var isOTP = t && (
                t.classList.contains("sendOTP") ||
                (t.closest && t.closest(".sendOTP"))
            );
            if (!isOTP) return;

            var okOTP = vOTP(elOTP);
            if (!okOTP) {
                e.preventDefault();
                e.stopImmediatePropagation();
                shake(elOTP);
                if (elOTP) elOTP.focus();
            }
        }, true);

        /* ------------------------------------------------------------------
           Clear server-side message when user starts correcting fields
        ------------------------------------------------------------------ */
        [elEmail, elPW].forEach(function (el) {
            if (!el) return;
            el.addEventListener("input", function () {
                if (elMsg) elMsg.textContent = "";
            });
        });

    }); // end DOMContentLoaded

})();
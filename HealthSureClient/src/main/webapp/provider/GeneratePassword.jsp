<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="f" uri="http://java.sun.com/jsf/core" %>
<%@ taglib prefix="h" uri="http://java.sun.com/jsf/html" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<f:view>
<!DOCTYPE html>
<html>
  <head>
    <title>Generate Password</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>

    <style>
      .message-container ul {
        list-style-type: none;
        background-color: #ffe6e6;
        color: #c62828;
        padding: 0.5rem 1rem;
        margin-bottom: 0.5rem;
        border-radius: 0.5rem;
        font-weight: 500;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
      }
      .icon-section {
        background: linear-gradient(135deg, #60a5fa, #3b82f6);
      }
    </style>

    <script>
  function togglePwdInstructions() {
    const panel = document.getElementById('pwdInstructions')
                   || document.querySelector('[id$="pwdInstructions"]');
    if (panel) panel.classList.toggle('hidden');
  }

  function checkRequirements(value) {
    const rules = [
      { regex: /.{8,}/, el: document.getElementById('reqLength') },
      { regex: /[A-Z]/,   el: document.getElementById('reqUpper')  },
      { regex: /[a-z]/,   el: document.getElementById('reqLower')  },
      { regex: /[0-9]/,   el: document.getElementById('reqNumber') },
      { regex: /[^A-Za-z0-9]/, el: document.getElementById('reqSpecial') }
    ];
    rules.forEach(r => {
      if (!r.el) return;
      const ok = r.regex.test(value);
      r.el.classList.toggle('text-green-500', ok);
      r.el.classList.toggle('text-red-500',   !ok);
      r.el.querySelector('span').textContent = ok ? '✓' : '✗';
    });
  }

  function toggleRequirementList() {
    const list = document.getElementById('reqList')
               || document.querySelector('[id$="reqList"]');
    const icon = document.getElementById('reqToggleIcon')
               || document.querySelector('[id$="reqToggleIcon"]');
    if (!list || !icon) return;
    list.classList.toggle('hidden');
    icon.classList.toggle('fa-chevron-down');
    icon.classList.toggle('fa-chevron-up');
  }

  function checkStrength(el) {
    const v = el.value || '';
    checkRequirements(v);

    const tests = [
      v.length >= 8,
      v.length >= 12,
      /[A-Z]/.test(v),
      /[a-z]/.test(v),
      /[0-9]/.test(v),
      /[^A-Za-z0-9]/.test(v)
    ];
    const score = tests.filter(Boolean).length;
    const levels = [
      ['bg-red-500',    'Very Weak'],
      ['bg-red-500',    'Very Weak'],
      ['bg-yellow-400', 'Weak'],
      ['bg-yellow-400',  'Fair'],
      ['bg-green-600',  'Good'],
      ['bg-green-600',   'Strong']
    ];
    const idx = Math.min(score, levels.length - 1);
    const pct = Math.round((score / tests.length) * 100);
    const [colorClass, labelText] = levels[idx];

    const bar   = document.querySelector('[id$="strengthIndicator"]');
    const label = document.querySelector('[id$="strengthText"]');
    if (!bar || !label) return;

    bar.style.width = pct + '%';
    bar.className    = 'h-full transition-all rounded ' + colorClass;
    label.textContent = labelText;
  }

  function validateEmailField() {
    const e   = document.querySelector('[id$="email"]');
    const msg = document.getElementById('msgEmail');
    const valid = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(e.value);

    if (!valid) {
      msg.textContent = 'Enter a valid email';
      msg.classList.remove('hidden');
      Toastify({
        text:     'Invalid email format',
        duration: 3000,
        gravity:  'top',
        position: 'center',
        style:    { background: '#f56565', color: '#fff', borderRadius: '6px' }
      }).showToast();
    } else {
      msg.textContent = '';
      msg.classList.add('hidden');
    }
  }

  function validateConfirmField() {
    const p   = document.querySelector('[id$="newPwd"]').value;
    const cEl = document.querySelector('[id$="confirmPwd"]');
    const msg = document.getElementById('msgConfirmPwd');

    if (cEl.value !== p) {
      msg.textContent = 'Passwords do not match';
      msg.classList.remove('hidden');
      Toastify({
        text:     'Passwords do not match',
        duration: 3000,
        gravity:  'top',
        position: 'center',
        style:    { background: '#f56565', color: '#fff', borderRadius: '6px' }
      }).showToast();
    } else {
      msg.textContent = '';
      msg.classList.add('hidden');
    }
  }

  function initPasswordToggles() {
    const pairs = [
      ['newPwd',     'toggleNewPwdIcon'],
      ['confirmPwd', 'toggleConfirmPwdIcon']
    ];

    pairs.forEach(([fieldSuffix, iconSuffix]) => {
      const input = document.querySelector('[id$="' + fieldSuffix + '"]');
      const icon  = document.querySelector('[id$="' + iconSuffix  + '"]');
      if (!input || !icon) return;

      icon.classList.add('hidden');
      input.addEventListener('input', () => {
        if (input.value) {
          icon.classList.remove('hidden');
        } else {
          icon.classList.add('hidden');
          input.type = 'password';
          icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
      });

      icon.addEventListener('click', () => {
        if (input.type === 'password') {
          input.type = 'text';
          icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
          input.type = 'password';
          icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
      });
    });
  }

  document.addEventListener('DOMContentLoaded', () => {
    const pwdField    = document.querySelector('[id$="newPwd"]');
    const emailField  = document.querySelector('[id$="email"]');
    const confirmField = document.querySelector('[id$="confirmPwd"]');
    const instrLink   = document.querySelector('[id$="pwdInstructionsLink"]')
                      || document.querySelector('a[href="#pwdInstructions"]');
    const reqToggle   = document.querySelector('[id$="reqToggleIcon"]');

    if (pwdField) {
      pwdField.addEventListener('input', e => checkStrength(e.target));
      pwdField.addEventListener('blur',  e => checkStrength(e.target));
    }

    if (emailField) {
      emailField.addEventListener('blur', validateEmailField);
    }

    if (confirmField) {
      confirmField.addEventListener('blur', validateConfirmField);
    }

    if (instrLink) {
      instrLink.addEventListener('click', togglePwdInstructions);
    }

    if (reqToggle) {
      reqToggle.addEventListener('click', toggleRequirementList);
    }

    initPasswordToggles();
  });
</script>
  </head>

  <body class="min-h-screen bg-gray-100 flex items-center justify-center py-10 px-4">
    <div class="bg-white rounded-lg shadow-2xl w-full max-w-5xl flex flex-col md:flex-row overflow-hidden">
      <div class="icon-section md:w-1/2 flex items-center justify-center p-10 text-white">
        <div class="text-center">
          <i class="fas fa-key text-6xl mb-4"></i>
          <h3 class="text-2xl font-semibold">Secure Access</h3>
          <p class="mt-2 text-lg">Strong passwords protect your data.<br/>Stay secure with Infinite HealthSure.</p>
        </div>
      </div>

      <div class="md:w-1/2 p-8">
        <h2 class="text-2xl font-bold text-gray-700 mb-6 text-center">Generate Password</h2>

        <h:form id="genPwdForm" prependId="false">
          <div class="message-container">
            <h:messages globalOnly="true" layout="list" />
          </div>

          <div class="mb-5">
            <label for="email" class="block text-gray-700 mb-1">
              <i class="fas fa-envelope mr-1 text-gray-500"></i>Email
            </label>
            <h:inputText
              id="email"
              value="#{providerController.provider.email}"
              readonly="true"
              styleClass="w-full border border-gray-300 rounded px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500" />
            <span id="msgEmail" class="hidden text-red-500 text-sm mt-1"></span>
          </div>

          <div class="mb-5 relative">
            <label for="newPwd" class="block text-gray-700 mb-1">
              <i class="fas fa-lock mr-1 text-gray-500"></i>New Password
            </label>
            <div class="relative">
  <h:inputSecret
    id="newPwd"
    value="#{providerController.provider.newPassword}"
    styleClass="w-full pr-10 border border-gray-300 rounded px-3 py-2
                focus:outline-none focus:ring-2 focus:ring-blue-500" />

  <!-- eye-icon; starts hidden, your initPasswordToggles() will toggle it -->
  <i id="toggleNewPwdIcon"
     class="fas fa-eye absolute right-3 top-1/2 transform -translate-y-1/2
            cursor-pointer text-gray-500 hidden">
  </i>
</div>

              

            <div class="h-2 bg-gray-200 rounded mt-2 overflow-hidden">
              <div id="strengthIndicator" class="h-full transition-all bg-red-500" style="width:0%"></div>
            </div>
            <div class="mt-1">
              <span id="strengthText" class="text-sm font-medium text-gray-700">Very Weak</span>
            </div>

            <div class="mt-2 text-sm">
  <a
    href="javascript:void(0)"
    onclick="toggleRequirementList()"
    class="font-medium text-blue-600 underline flex items-center"
  >
    <i class="fas fa-info-circle mr-2"></i>
    Password must contain
    <i id="reqToggleIcon" class="fas fa-chevron-down ml-auto text-gray-500"></i>
  </a>

  <ul
    id="reqList"
    class="hidden pl-0 list-none space-y-1 mt-2 text-sm"
  >
    <li id="reqLength"  class="flex items-center text-red-500">
      <span class="mr-2">✗</span>8 or more characters
    </li>
    <li id="reqUpper"   class="flex items-center text-red-500">
      <span class="mr-2">✗</span>Uppercase letter (A–Z)
    </li>
    <li id="reqLower"   class="flex items-center text-red-500">
      <span class="mr-2">✗</span>Lowercase letter (a–z)
    </li>
    <li id="reqNumber"  class="flex items-center text-red-500">
      <span class="mr-2">✗</span>Number (0–9)
    </li>
    <li id="reqSpecial" class="flex items-center text-red-500">
      <span class="mr-2">✗</span>Special character (!@#$%&*)
    </li>
  </ul>
</div>

          </div> 

          <div class="mb-6 relative">
            <label for="confirmPwd" class="block text-gray-700 mb-1">
              <i class="fas fa-lock-check mr-1 text-gray-500"></i>Confirm Password
            </label>
            <div class="relative mt-4">
  <h:inputSecret
    id="confirmPwd"
    value="#{providerController.provider.confirmPassword}"
    styleClass="w-full pr-10 border border-gray-300 rounded px-3 py-2
                focus:outline-none focus:ring-2 focus:ring-blue-500" />

  <i id="toggleConfirmPwdIcon"
     class="fas fa-eye absolute right-3 top-1/2 transform -translate-y-1/2
            cursor-pointer text-gray-500 hidden">
  </i>
</div>

            
            <span id="msgConfirmPwd" class="hidden text-red-500 text-sm mt-1"></span>
          </div>

          <h:commandButton
            value="Generate Password"
            action="#{providerController.updatePassword}"
            styleClass="w-full bg-blue-600 text-white py-3 rounded hover:bg-green-700 
                        focus:outline-none focus:ring-2 focus:ring-blue-500 transition"  style="border-radius: 2.25rem;" 
            onclick="Toastify({
                           text: 'Password Generated Successfully',
                           duration: 5000,
                           gravity: 'top',
                           position: 'center',
                           style: { background: '#4CAF50' }
                           }).showToast();"/>
        </h:form>
      </div>
    </div>
  </body>
</html>
</f:view>
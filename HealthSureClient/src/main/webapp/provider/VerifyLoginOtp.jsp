<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="f" uri="http://java.sun.com/jsf/core" %>
<%@ taglib prefix="h" uri="http://java.sun.com/jsf/html" %>

<!DOCTYPE html>
<html>
<f:view>
<head>
    <title>Enter OTP</title>
    <style>
    
    .message-container ul  {
    list-style-type: none;
	background-color: #ffe6e6; /* Light red background for visibility */
	color: #c62828; /* Strong red text */
	padding: 0.5rem 1rem;
	margin-bottom: 0.5rem;
	border-radius: 0.5rem;
	font-weight: 500;
	box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
    }
      body {
        font-family: Arial, sans-serif;
        background: white;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 97vh;
      }
      .container {
        background: #fff;
        padding: 40px 30px;
        border-radius: 20px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        width: 450px;
        text-align: center;
      }
      h2 {
        margin-bottom: 25px;
        color: #333;
      }
      label {
        display: block;
        text-align: left;
        margin: 15px 0 5px 0;
        font-weight: 600;
      }
      input[type="text"] {
        width: 100%;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 16px;
      }
      .btn {
        width: 35%;
        padding: 12px;
        margin-top: 20px;
        background-color: #4a90e2;
        border: none;
        color: white;
        font-weight: bold;
        border-radius: 8px;
        cursor: pointer;
        font-size: 18px;
      }
      .btn:hover {
        background-color: green;
      }
      #timer {
        font-weight: bold;
        color: #d9534f;
        margin-top: 10px;
      }
      .resend-link {
        display: inline-block;
        margin-top: 10px;
        color: #007bff;
        cursor: pointer;
      }
      .resend-link:hover {
        text-decoration: underline;
      }
    </style>

    <!-- Countdown Timer Script -->
  <script>
    function startTimer() {
      var duration = 60 * 2; // minutes * seconds
      var display = document.getElementById('timer');
      var timer = duration, minutes, seconds;
      var interval = setInterval(function () {
        minutes = Math.floor(timer / 60);
        seconds = timer % 60;
        display.textContent = 
          (minutes < 10 ? '0' + minutes : minutes) + ':' + 
          (seconds < 10 ? '0' + seconds : seconds);
        if (--timer < 0) {
          clearInterval(interval);
          document.querySelector('[action*="resendOtp"]').click();
        }
      }, 1000);
    }

    // Start timer on page load
    window.addEventListener('load', startTimer);
  </script>
</head>
<body>
  <div class="container">
    <h:form>
      <h2>Enter OTP</h2>

      <!-- Message block for feedback -->
      <div class="message-container">
			<h:messages globalOnly="true" layout="list" />
		</div>
      
      <label for="email">Email:</label>
      <h:inputText id="email" value="#{providerController.email}" required="true" readonly="true"/>
      <h:message for="email" style="color:red;" />

      <label for="otpCode">OTP Code:</label>
      <h:inputText id="otpCode" value="#{providerController.otpCode}"  />
      <h:message for="otpCode" style="color:red;" />
      
      <h:commandLink id="resendOtpBtn"
                     value="Resend OTP"
                     action="#{providerController.resendLoginOtp}"
                     styleClass="resend-link" />

      <!-- Countdown timer -->
        <div id="countdown" class="text-center text-sm text-gray-600 mb-4">
        Time remaining: 
        <span id="timer">02:00</span></div>

      <h:commandButton value="Verify OTP"
                       action="#{providerController.verifyLoginOtp}"
                       styleClass="btn" />
                       <br/>

    </h:form>
  </div>
</body>
</f:view>
</html>



<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%> <%@ taglib prefix="f" uri="http://java.sun.com/jsf/core" %> <%@ taglib prefix="h" uri="http://java.sun.com/jsf/html" %> <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<f:view>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Provider Login - Infinite HealthSure</title>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css"/>
<script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>
<style>
body 
{
margin: 0;
font-family: 'Segoe UI', sans-serif;
background-color: #f8fafc;
display: flex;
height: 100vh;
}
.container 
{
display: flex;
width: 55%;
max-width: 1000px;
margin: auto;
box-shadow: 0 4px 14px rgba(0, 0, 0, 0.1);
border-radius: 12px;
overflow: hidden;
}
.icon-section 
{
flex: 1;
background: linear-gradient(to bottom right, #4f46e5, #6366f1);
color: white;
display: flex;
justify-content: center;
align-items: center;
flex-direction: column;
padding: 2rem;
}
.icon-section i 
{
font-size: 6rem;
margin-bottom: 1rem;
}
.form-section 
{
flex: 1;
padding: 3rem 2rem;
background: #ffffff;
display: flex;
flex-direction: column;
justify-content: center;
}
.login-header 
{
text-align: center;
margin-bottom: 2rem;
}
.login-header h2 
{
color: #1f2937;
margin: 0.5rem 0;
}
.subtitle 
{
color: #6b7280;
font-size: 0.9rem;
}
.input-group 
{
position: relative;
margin-bottom: 1.5rem;
}
.input-group i.prefix 
{
position: absolute;
left: 12px;
top: 50%;
transform: translateY(-50%);
color: #9ca3af;
}
.input-group i.toggle-password 
{
position: absolute;
right: 25px;
top: 50%;
transform: translateY(-50%);
color: #9ca3af;cursor: pointer;
}
.input-field 
{
width: 75%;
padding: 0.75rem 2.5rem;
border: 1px solid #d1d5db;
border-radius: 10px;
font-size: 1rem;
background-color: #f9fafb;
}
.input-field:focus 
{
border-color: #4f46e5;
outline: none;
}
.btn-wrapper 
{
text-align: center;
margin-top: 1rem;
}
.btn 
{
width: 70%;
padding: 0.75rem;
background-color: #4f46e5;
color: white;
border: none;
border-radius: 10px;
font-weight: bold;cursor: pointer;
font-size: 1rem;
}
.btn:hover 
{
background-color: #4338ca;
}
.link 
{
display: block;
text-align: center;
margin-top: 1rem;
font-size: 0.9rem;
color: #4f46e5;
text-decoration: none;
}
.link:hover 
{
text-decoration: underline;
}
.error-message 
{
color: #dc2626;
font-size: 0.85rem;
margin-top: 0.25rem;
padding-left: 2.5rem;
}
.message-container ul 
{
list-style-type: none;
background-color: #ffe6e6;
color: #b91c1c;
padding: 0.5rem 1rem;
border-radius: 8px;
font-weight: 500;
margin-bottom: 1rem;
}
</style>

<script>
function togglePassword() {
const pwd = document.getElementById('loginForm:password');
const icon = document.getElementById('togglePwdIcon');
if (pwd.type === 'password') {
pwd.type = 'text';
icon.classList.replace('fa-eye', 'fa-eye-slash');
}
else {
pwd.type = 'password';
icon.classList.replace('fa-eye-slash', 'fa-eye');
}
}
</script>
</head>
<body><div class="container"><!-- Left: Icon Section -->
<div class="icon-section">
<i class="fas fa-user-md"></i>
<h2>Secure Provider Access</h2>
<p>Connect with Infinite HealthSure seamlessly and securely.</p>
</div>

<!-- Right: Form Section -->
<div class="form-section">
  <h:form id="loginForm">
    <div class="login-header">
      <h2>Provider Login</h2>
      <div class="subtitle">Access your Infinite HealthSure Dashboard</div>
    </div>

    <!-- Global Messages -->
    <div class="message-container">
      <h:messages globalOnly="true" layout="list" />
    </div>

    <!-- Email -->
    <div class="input-group">
      <i class="fas fa-envelope prefix"></i>
      <h:inputText id="email"
                   value="#{providerController.provider.email}"
                   required="true"
                   requiredMessage="Email is required"
                   styleClass="input-field" />
      <h:message for="email" styleClass="error-message"/>
    </div>

    <!-- Password -->
    <div class="input-group">
      <i class="fas fa-lock prefix"></i>
      <h:inputSecret id="password"
                     value="#{providerController.provider.password}"
                     required="true"
                     requiredMessage="Password is required"
                     styleClass="input-field" />
      <i id="togglePwdIcon" class="fas fa-eye toggle-password" onclick="togglePassword()"></i>
      <h:message for="password" styleClass="error-message"/>
    </div>

    <!-- Centered Login Button -->
    <div class="btn-wrapper">
      <h:commandButton value="Login" action="#{providerController.login}" styleClass="btn" />
    </div>

    <!-- Links -->
    <h:outputLink value="ForgotPassword.jsf" styleClass="link">Forgot Password?</h:outputLink>
    <h:outputLink value="LoginWithOtp.jsf" styleClass="link">Login With OTP</h:outputLink>
    <h:outputLink value="SignUp.jsf" styleClass="link">New User? Sign Up</h:outputLink>

  </h:form>
</div>


</div>
<!-- Toast success + redirect -->
<c:url var="dashboardUrl" value="/dashboard.xhtml" />
 <c:if test="${not empty facesContext.messageList}"> 
 <script type="text/javascript"> 
 (function showLoginSuccess() {
	  if (typeof Toastify === 'undefined') {
		   setTimeout(showLoginSuccess, 100);
		    return; 
		    } 
	    <c:forEach var="msg" items="${facesContext.messageList}"> 
	    <c:if test="${msg.summary eq 'Login Successful'}"> 
	    Toastify({
		     text: "${fn:escapeXml(msg.summary)}", 
		     duration: 3000, 
		     close: true, 
		     gravity: "top", 
		     position: "center", 
		     style: { background: "#4caf50", 
			 color: "#fff", 
			 borderRadius: "6px" }
		  }).showToast();
        setTimeout(function() {
          window.location.href = '${dashboardUrl}';
        }, 4000);
      </c:if>
    </c:forEach>
  })();
</script>
</c:if>
</body></html></f:view>

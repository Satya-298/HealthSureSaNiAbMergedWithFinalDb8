<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%> 
<%@ taglib prefix="f" uri="http://java.sun.com/jsf/core" %> 
<%@ taglib prefix="h" uri="http://java.sun.com/jsf/html" %>

<!DOCTYPE html>
<html>
<f:view>
<head>

<title>Login with OTP</title>
<style>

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
width: 30%;
padding: 12px;
margin-top: 22px;
background-color: #4a90e2;
border: none;
color: white;
font-weight: bold;
border-radius: 25px;
cursor: pointer;
font-size: 18px;
}
.btn:hover {
background-color: green;
}
.link:hover 
{
text-decoration: underline;
}
.message-container ul {
list-style-type: none;
background-color: #ffe6e6;
color: #c62828;
padding: 0.5rem 1rem;
margin-bottom: 0.5rem;
border-radius: 0.5rem;
font-weight: 500;
}
</style>
</head>
<body>
<div class="container">
<h:form>
<h2>Login with OTP</h2>
  <div class="message-container">
    <h:messages globalOnly="true" layout="list" />
  </div>

  <label for="email">Email:</label>
  <h:inputText id="email" 
               value="#{providerController.email}" 
               required="true" />
  <h:message for="email" style="color:red;" />
  

  <h:commandButton value="Send OTP"
                   action="#{providerController.sendOtpForLogin}"
                   styleClass="btn"/>
                   
    <h:commandButton value="← Back" 
                     action="/home/Home.jsp?faces-redirect=true"
                     immediate="true" 
                     styleClass="btn" style="border-radius: 1.25rem;"/>
                     
                     <br/>
                   
  <h:outputLink value="Login.jsf" styleClass="link">🗝️ Login With Password</h:outputLink>
                   
</h:form>
</div>
</body>
</f:view>
</html>

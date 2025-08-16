<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="f" uri="http://java.sun.com/jsf/core"%>
<%@taglib prefix="h" uri="http://java.sun.com/jsf/html"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>


<!DOCTYPE html>
<html >
<f:view>
  <head>
    <meta charset="UTF-8"/>
    <title>Provider SignUp</title>
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>

    <!-- Google Font & Tailwind -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"/>
   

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

      body { font-family: 'Poppins', sans-serif; }
      /* override Tailwind for floating labels */
      .form-group input::placeholder { color: transparent; }
      .form-group label {
        transition: transform .2s, color .2s;
      }
      .form-group input:focus + label,
      .form-group input:not(:placeholder-shown) + label {
        transform: translateY(1.25rem) scale(.85);
        color: #3b82f6; /* blue-500 */
      }
    </style>
  </head>

  <body class="min-h-screen bg-gradient-to-br from-indigo-50 to-indigo-100 flex items-center justify-center p-4">
    <div class="w-full max-w-5xl bg-white rounded-2xl shadow-2xl overflow-hidden grid grid-cols-1 lg:grid-cols-2">
      
      <!-- Left Visual Panel -->
      <div class="hidden lg:flex flex-col items-center justify-center bg-gradient-to-tr from-indigo-600 to-purple-600 text-white p-10">
        <i class="fas fa-user-md text-6xl mb-6"></i>
        <h2 class="text-3xl font-semibold mb-2">Join HealthSure</h2>
        <p class="text-center text-indigo-100">
          Sign up to manage appointments, verify patients,<br/>
          and view reports in one sleek dashboard.
        </p>
      </div>

     <!-- Right Form Panel -->
<div class="p-8"><h:form prependId="false" styleClass="space-y-6">
<h2 class="text-2xl font-semibold text-gray-800 text-center">
  Provider Sign-Up
</h2>

<div class="message-container">
			<h:messages globalOnly="true" layout="list" showDetail="true" showSummary="true" />
		</div>
 

<div class="grid grid-cols-1 md:grid-cols-2 gap-6">

  <!-- Provider Name -->
  <div class="form-group mb-4 md:col-span-2">
  <h:outputLabel for="Provider Name" 
                 styleClass="block text-gray-700 mb-1">
  <span class="text-red-500">*</span>Provider Name</h:outputLabel>
    <h:inputText
      id="providerName"
      value="#{providerController.provider.providerName}"
      required="true"
      requiredMessage="Provider name is required"
      styleClass="block w-full border border-gray-300 
                  focus:border-blue-500 py-2 px-3 resize-none rounded" />
    
    <h:message for="providerName" styleClass="text-red-500 text-sm mt-1" />
  </div>

  <!-- Hospital Name -->
  <div class="form-group mb-4 md:col-span-2">
  <h:outputLabel for="Hospital Name" 
                 styleClass="block text-gray-700 mb-1">
  <span class="text-red-500">*</span>Hospital Name</h:outputLabel>
    <h:inputText
      id="hospitalName"
      value="#{providerController.provider.hospitalName}"
      required="true"
      requiredMessage="Hospital name is required"
      styleClass="block w-full border border-gray-300 
                  focus:border-blue-500 py-2 px-3 resize-none rounded" />
   
    <h:message for="hospitalName" styleClass="text-red-500 text-sm mt-1" />
  </div>

  <!-- Telephone -->
  <div class="form-group mb-4 md:col-span-2">
  <h:outputLabel for="Phone number" 
                 styleClass="block text-gray-700 mb-1">
  <span class="text-red-500">*</span>Phone Number</h:outputLabel>
    <h:inputText
      id="telephone"
      value="#{providerController.provider.telephone}"
      maxlength="10"
      required="true"
      requiredMessage="Phone number is required"
      styleClass="block w-full border border-gray-300 
                  focus:border-blue-500 py-2 px-3 resize-none rounded" />
    
    <h:message for="telephone" styleClass="text-red-500 text-sm mt-1" />
  </div>

  <!-- Email -->
  <div class="form-group mb-4 md:col-span-2">
  <h:outputLabel for="email" 
                 styleClass="block text-gray-700 mb-1">
  <span class="text-red-500">*</span> Email</h:outputLabel>
    <h:inputText id="email"
                 value="#{providerController.provider.email}"
                 required="true"
                 requiredMessage="Email is required"
                 styleClass="block w-full border border-gray-300 
                             focus:border-blue-500 py-2 px-3 resize-none rounded" />
    
    <h:message for="email" styleClass="text-red-500 text-sm mt-1 block" />
  </div>

  <!-- Address -->
  <div class="form-group mb-4 md:col-span-2">
  <h:outputLabel for="address" 
                 styleClass="block text-gray-700 mb-1">
  <span class="text-red-500">*</span> Address</h:outputLabel>
  <h:inputTextarea id="address" 
                   value="#{providerController.provider.address}" 
                   rows="3" 
                   required="true" 
                   requiredMessage="Address is required" 
                   styleClass="block w-full border border-gray-300 
                               focus:border-blue-500 py-2 px-3 resize-none rounded" />
  <h:message for="address" styleClass="text-red-500 text-sm mt-1 block" />
  </div>


  <!-- City -->
  <div class="form-group mb-4 md:col-span-2">
  <h:outputLabel for="City" 
                 styleClass="block text-gray-700 mb-1">
  <span class="text-red-500">*</span> City</h:outputLabel>
    <h:inputText
      id="city"
      value="#{providerController.provider.city}"
      required="true"
      requiredMessage="City is required"
      styleClass="block w-full border border-gray-300 
                  focus:border-blue-500 py-2 px-3 resize-none rounded" />
    
    <h:message for="city" styleClass="text-red-500 text-sm mt-1" />
  </div>

  <!-- State -->
  <div class="form-group mb-4 md:col-span-2">
  <h:outputLabel for="State" 
                 styleClass="block text-gray-700 mb-1">
  <span class="text-red-500">*</span> State</h:outputLabel>
    <h:inputText
      id="state"
      value="#{providerController.provider.state}"
      required="true"
      requiredMessage="State is required"
      styleClass="block w-full border border-gray-300 
                  focus:border-blue-500 py-2 px-3 resize-none rounded" />
                  
    <h:message for="state" styleClass="text-red-500 text-sm mt-1" />
  </div>

  <!-- Zipcode -->
  <div class="form-group mb-4 md:col-span-2">
  <h:outputLabel for="Zipcode" 
                 styleClass="block text-gray-700 mb-1">
  <span class="text-red-500">*</span> Zipcode</h:outputLabel>
    <h:inputText
      id="zipcode"
      value="#{providerController.provider.zipcode}"
      maxlength="6"
      required="true"
      requiredMessage="Zipcode is required"
      styleClass="block w-full border border-gray-300 
                  focus:border-blue-500 py-2 px-3 resize-none rounded" />
                  
    <h:message for="zipcode" styleClass="text-red-500 text-sm mt-1" />
  </div>
</div>

<!-- Submit Button -->
<div class="text-center mt-6">
  <h:commandButton value="← Back" 
                     action="Provider.jsp?faces-redirect=true"
                     immediate="true" 
                     styleClass="bg-green-600 hover:bg-blue-700 text-white 
                               font-bold py-2 px-6 rounded shadow-md" style="border-radius: 1.25rem;"/>
                     
  <h:commandButton value="Sign Up"
                   action="#{providerController.register}"
                   styleClass="bg-green-600 hover:bg-green-700 text-white 
                               font-bold py-2 px-6 rounded shadow-md" style="border-radius: 1.25rem;"
                   onclick="Toastify({
                            text: 'Provider Registered Successfully',
                            duration: 4000,
                            gravity: 'top',
                            position: 'center',
                            style: { background: '#4CAF50' }
                            }).showToast();"/>
              
</div>
</h:form>
</div>
</div>
    
<script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>

<c:if test="${not empty facesContext.messageList}">
  <script type="text/javascript">
    (function showSuccessToasts() {
      if (typeof Toastify === 'undefined') {
        setTimeout(showSuccessToasts, 100);
        return;
      }

      <c:forEach var="msg" items="${facesContext.messageList}">
        <c:if test="${msg.severity == 'INFO'}">
          Toastify({
            text: "${fn:escapeXml(msg.summary)}",
            duration: 4000,
            gravity: "top",
            position: "center",
            style: {
              background: "#4caf50",
                   color: "#fff",
            borderRadius: "6px"
            }
          }).showToast();
        </c:if>
      </c:forEach>
    })();
  </script>
</c:if>
  </body>
</f:view>
</html>
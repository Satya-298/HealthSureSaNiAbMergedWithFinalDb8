<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>
<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>

<f:view>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Change Password</title>
    <link
      rel="stylesheet"
      href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
    />
    <style>
      body {
        background: linear-gradient(to right, #ece9e6, #ffffff);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        animation: fadeIn 1s ease-in;
      }
      @keyframes fadeIn {
        from { opacity: 0; }
        to   { opacity: 1; }
      }
      .card {
        border-radius: 0.75rem;
        border: 1px solid #dee2e6;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        transition: transform 0.3s ease;
      }
      .card:hover {
        transform: scale(1.02);
      }
      .form-label {
        font-weight: 600;
        color: #343a40;
      }
      .form-group {
        position: relative;
      }
      .form-group::before {
        content: "🔒";
        position: absolute;
        left: 12px;
        top: 12px;
        font-size: 1rem;
      }
      .form-control {
        padding-left: 2.5rem;
        border-radius: 0.25rem;
      }
      .error {
        color: #dc3545;
        font-size: 0.9rem;
      }
      .btn-primary {
        background-color: #0062cc;
        border: none;
        font-weight: bold;
        transition: background-color 0.3s ease;
      }
      .btn-primary:hover {
        background-color: #004085;
      }
      .btn-link {
        font-size: 0.95rem;
        color: #007bff;
      }
      .btn-link:hover {
        text-decoration: underline;
      }
      .alert-info {
        background-color: #e2f0fb;
        color: #0c5460;
        border-color: #bee5eb;
        font-size: 0.95rem;
      }
    </style>
  </head>

  <body>
    <h:form id="changePwdForm">
      <div class="container py-5">
        <div class="row justify-content-center">
          <div class="col-md-6">
            <div class="card p-4">

              <!-- Password requirements -->
              <div class="alert alert-info" role="alert">
                <strong>Password Requirements:</strong>
                <ul class="mb-0">
                  <li>Use letters, digits &amp; special characters</li>
                  <li>8–12 characters in length</li>
                  <li>New &amp; confirm must match</li>
                  <li>No reuse of your last 3 passwords</li>
                </ul>
              </div>

              <!-- DAO / global errors -->
              <h:messages globalOnly="true"
                          layout="list"
                          styleClass="error mb-3"/>

              <!-- Old Password -->
              <div class="form-group">
                <h:outputLabel for="oldPwd"
                               value="Old Password"
                               styleClass="form-label"/>
                <h:inputSecret id="oldPwd"
                               value="#{providerController.oldPassword}"
                               required="true"
                               styleClass="form-control"/>
                <h:message for="oldPwd"
                           styleClass="error mt-1"/>
              </div>

              <!-- New Password -->
              <div class="form-group">
                <h:outputLabel for="newPwd"
                               value="New Password"
                               styleClass="form-label"/>
                <h:inputSecret id="newPwd"
                               value="#{providerController.newPassword}"
                               required="true"
                               styleClass="form-control"/>
                <h:message for="newPwd"
                           styleClass="error mt-1"/>
              </div>

              <!-- Confirm Password -->
              <div class="form-group">
                <h:outputLabel for="confirmPwd"
                               value="Confirm Password"
                               styleClass="form-label"/>
                <h:inputSecret id="confirmPwd"
                               value="#{providerController.confirmPassword}"
                               required="true"
                               styleClass="form-control"/>
                <h:message for="confirmPwd"
                           styleClass="error mt-1"/>
              </div>

              <!-- Submit -->
              <div class="form-group">
                <h:commandButton value="Update Password"
                                 action="#{providerController.changePassword}"
                                 styleClass="btn btn-primary btn-block"/>
              </div>

              <!-- Navigation -->
              <div class="text-center">
                <h:commandLink value="Back to Dashboard"
                               action="HomePage.jsp?faces-redirect=true"
                               styleClass="btn btn-link"/>
              </div>
              <div class="text-center mt-2">
                <h:commandLink
                    value="ForgotPassword"
                    action="ForgotPassword.jsp"
                    styleClass="btn btn-secondary flex-fill mr-2"
                  />
              </div>

            </div>
          </div>
        </div>
      </div>
    </h:form>

    <!-- Bootstrap JS + dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script
      src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"
    ></script>
  </body>
</html>
</f:view>

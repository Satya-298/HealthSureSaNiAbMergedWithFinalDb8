<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Doctor Availability - Menu</title>
    <link rel="stylesheet" type="text/css" href="/HealthSureClient/resources/css/provider.css" />
    <style>
        .menu-dashboard {
            max-width: 800px;
            margin: 2rem auto;
        }
        
        .menu-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-top: 2rem;
        }
        
        .menu-card {
            background-color: white;
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            text-align: center;
            transition: transform 0.2s;
        }
        
        .menu-card:hover {
            transform: translateY(-5px);
        }
        
        .menu-card-icon {
            font-size: 2rem;
            margin-bottom: 1rem;
        }
        
        .menu-card-title {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 1rem;
            color: #374151;
        }
        
        .action-button.cyan {
            background-color: #06b6d4;
            color: white;
        }
        
        .action-button.cyan:hover {
            background-color: #0891b2;
        }
    </style>
</head>
<body class="center-wrapper">
<f:view>
    <!-- 🌐 Navigation -->
    <jsp:include page="/navbar/NavProvider.jsp" />

    <!-- 👋 Welcome Message -->
    <div class="container-xl">
        <h2 class="welcome-heading">
            Welcome, <h:outputText value="#{providerBean.providerName}" /> 👋
        </h2>
        <p class="subtext">Manage your doctor availability and patient records</p>
    </div>

    <!-- 🚀 Main Menu Actions -->
    <div class="container-xl menu-dashboard">
        <div class="menu-actions">
            <div class="menu-card">
                <div class="menu-card-icon">📅</div>
                <h3 class="menu-card-title">Availability Management</h3>
                
                <h:form>
                    <h:commandButton value="Add Doctor Availability"
                                   action="provider/ManageAvailability/addAvailability"
                                   styleClass="action-button btn-blue" />
                </h:form>
                
                <h:form>
                    <h:commandButton value="View/Update Availability"
                                   action="provider/ManageAvailability/listAvailabilityByDate"
                                   styleClass="action-button btn-indigo" style="margin-top: 0.5rem;" />
                </h:form>
                
                <h:form>
                    <h:commandButton value="View Appointments"
                                   action="provider/ManageAppointments/Appointments"
                                   styleClass="action-button btn-teal" style="margin-top: 0.5rem;" />
                </h:form>
            </div>
            
            <div class="menu-card">
                <div class="menu-card-icon">📋</div>
                <h3 class="menu-card-title">Patient Records</h3>
                
                <h:form>
                    <h:commandButton value="Search Medical History"
                                   action="provider/ManageMedicalProcedure/MedicalProcedureSearch"
                                   styleClass="action-button cyan" />
                </h:form>
                
                
            </div>
        </div>
    </div>

    <!-- 💡 Insights -->
    <div class="container-md">
        <div class="insight-box">
            <p class="insight-text">
                "Quality healthcare comes from both skill and availability - be there when your patients need you most."
            </p>
        </div>
    </div>

    <!-- 📎 Footer -->
    <jsp:include page="/footer/Footer.jsp" />
</f:view>
</body>
</html>
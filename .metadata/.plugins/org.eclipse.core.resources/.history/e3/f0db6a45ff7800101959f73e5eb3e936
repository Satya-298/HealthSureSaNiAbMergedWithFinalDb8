<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Update Doctor Availability</title>
    <link rel="stylesheet" type="text/css" href="/HealthSureClient/resources/css/provider.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
<style>
    /* Form Layout */
    .availability-form {
        max-width: 800px;
        margin: 2rem auto;
        padding: 2rem;
        position: relative;
    }
    
    .form-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 1.5rem;
        margin-top: 1.5rem;
    }
    
    .form-group {
        margin-bottom: 1rem;
        position: relative;
    }
    
    .full-width {
        grid-column: span 2;
    }
    
    .form-actions {
        grid-column: span 2;
        text-align: center;
        margin-top: 2rem;
        display: flex;
        justify-content: center;
        gap: 1rem;
    }
    
    /* Form Styling */
    .form-container {
        background-color: white;
        border-radius: 12px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
        padding: 2rem;
        position: relative;
    }
    
    label {
        font-weight: 600;
        color: #374151;
        margin-bottom: 0.5rem;
        display: block;
        margin-left: 10px;
    }
    
    input, select, textarea {
        width: 100%;
        padding: 0.75rem;
        border: 1px solid #e5e7eb;
        border-radius: 0.5rem;
        font-size: 1rem;
        transition: border-color 0.2s;
        margin-right: 15px;
    }
    
    .read-only-field {
        background-color: #f9fafb;
        color: #6b7280;
    }
    
    input:focus, select:focus, textarea:focus {
        outline: none;
        border-color: #3b82f6;
    }
    
    textarea {
        min-height: 100px;
    }
    
    .required:after {
        content: " *";
        color: #ef4444;
    }
    
    /* Time/Date Layout */
    .time-slot-container {
        display: grid;
        grid-template-columns: 1fr 1fr 1fr;
        gap: 1rem;
        margin-bottom: 1rem;
    }
    
    .date-container {
        grid-column: span 3;
        display: flex;
        justify-content: center;
    }
    
    .date-container .form-group {
        width: 50%;
    }
    
    /* Buttons */
    .action-button {
        padding: 0.75rem 1.5rem;
        border-radius: 0.5rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        border: none;
    }
    
    .action-button.btn-blue {
        background-color: #2563eb;
        color: white;
    }
    
    .action-button.btn-blue:hover {
        background-color: #1d4ed8;
    }
    
    .action-button.btn-secondary {
        background-color: #6b7280;
        color: white;
    }
    
    .action-button.btn-secondary:hover {
        background-color: #4b5563;
    }
    
    /* Error Message Styling */
    .error-message {
        color: #dc3545;
        font-size: 0.875rem;
        margin-top: 0.25rem;
        margin-left: 10px;
    }
    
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
	
    /* Loading Overlay */
    .loading-overlay {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(255, 255, 255, 0.8);
        display: flex;
        justify-content: center;
        align-items: center;
        z-index: 9999;
        backdrop-filter: blur(2px);
    }
    
    .loading-content {
        text-align: center;
        color: #2563eb;
        font-weight: bold;
        font-size: 1.2rem;
    }
    
    .loading-spinner {
        border: 5px solid #f3f3f3;
        border-top: 5px solid #3498db;
        border-radius: 50%;
        width: 50px;
        height: 50px;
        animation: spin 1s linear infinite;
        margin: 0 auto 1rem;
    }
    
    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }
    
    /* Disabled form during loading */
    .form-disabled {
        opacity: 0.7;
        pointer-events: none;
    }
    
    /* Doctor Info Card */
    .doctor-info-card {
        background-color: #f8f9fa;
        border-radius: 8px;
        padding: 1rem;
        margin-bottom: 1.5rem;
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 1rem;
        border: 1px solid #e5e7eb;
    }
    
    .doctor-info-label {
        font-weight: 600;
        color: #495057;
    }
    
    .doctor-info-value {
        color: #212529;
    }
    
    /* Radio Options */
    .radio-options-container {
        display: flex;
        gap: 2rem;
        align-items: center;
        margin-bottom: 1rem;
    }
    
    .radio-option {
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }
    
    .radio-option label {
        margin-bottom: 0;
        margin-left: 0;
    }
    
    /* Responsive Adjustments */
    @media (max-width: 768px) {
        .form-grid {
            grid-template-columns: 1fr;
        }
        
        .full-width {
            grid-column: span 1;
        }
        
        .time-slot-container {
            grid-template-columns: 1fr;
        }
        
        .date-container .form-group {
            width: 100%;
        }
        
        .radio-options-container {
            flex-direction: column;
            align-items: flex-start;
            gap: 1rem;
        }
        
        .doctor-info-card {
            grid-template-columns: 1fr;
        }
    }
</style>
</head>
<body class="center-wrapper">
<f:view>

    <!-- Navigation -->
    <jsp:include page="/navbar/NavProvider.jsp" />


	<div id="updatingOverlay" class="loading-overlay" style="display: none;">
    <div class="loading-content">
        <div class="loading-spinner"></div>
        <div>Updating...</div>
    </div>
	</div>
	
    <!-- Welcome Message -->
    <div class="container-xl">
        <h2 class="welcome-heading">
            Update Doctor Availability
        </h2>
        <p class="subtext">Modify existing time slots for patient appointments</p>
    </div>

    <!-- Main Form -->
    <div class="container-xl form-container availability-form" id="mainForm">
        <h:form id="availabilityForm">
        
        <div class="message-container">
				<h:messages globalOnly="true" layout="list" />
		</div>
		
            <div class="form-grid">
            
                <!-- Doctor Information Card -->
                <div class="full-width">
                    <div class="doctor-info-card">
                        <div>
                            <span class="doctor-info-label">Availability ID:</span>
                            <span class="doctor-info-value">
                                <h:outputText value="#{availabilityController.selectedAvailability.availabilityId}" />
                            </span>
                        </div>
                        
                        <div>
                            <span class="doctor-info-label">Doctor ID:</span>
                            <span class="doctor-info-value">
                                <h:outputText value="#{availabilityController.selectedAvailability.doctor.doctorId}" />
                            </span>
                        </div>
                        <div>
                            <span class="doctor-info-label">Doctor Name:</span>
                            <span class="doctor-info-value">
                                <h:outputText value="#{availabilityController.selectedAvailability.doctor.doctorName}" />
                            </span>
                        </div>
                        <div>
                            <span class="doctor-info-label">Specialization:</span>
                            <span class="doctor-info-value">
                                <h:outputText value="#{availabilityController.selectedAvailability.doctor.specialization}" />
                            </span>
                        </div>
                    </div>
                </div>
                
                <!-- Recurring Options -->
                <div class="full-width">
                    <div class="radio-options-container">
                        <div class="radio-option">
                            <h:outputLabel for="recurring" value="Recurring slots?" styleClass="required" />
                            <h:selectOneRadio id="recurring" value="#{availabilityController.selectedAvailability.recurring}" 
                                layout="lineDirection" onchange="submit()" readonly="true">
                                <f:selectItem itemValue="true" itemLabel="Yes" />
                                <f:selectItem itemValue="false" itemLabel="No" />
                            </h:selectOneRadio>
                            <h:message for="recurring" styleClass="error-message" />
                        </div>
                        
                        <div class="radio-option">
                            <h:outputLabel value="Slot Type:" />
                            <h:outputText value="#{availabilityController.selectedAvailability.slotType}" />
                            
                            <h:inputHidden value="#{availabilityController.selectedAvailability.slotType}" />
                        </div>
                    </div>
                </div>

                <!-- Time Slots -->
                <div class="full-width">
                    <div class="time-slot-container">
                        <div class="form-group">
                            <h:outputLabel for="startTime" styleClass="required" value="Start Time:" />
                            <h:inputText id="startTime" value="#{availabilityController.selectedAvailability.startTime}">
                                <f:convertDateTime pattern="HH:mm" />
                         		<f:converter converterId="timeConverter" />
                            </h:inputText>
                            <h:message for="startTime" styleClass="error-message" />
                        </div>
                        
                        <div class="form-group">
                            <h:outputLabel for="endTime" styleClass="required" value="End Time:" />
                            <h:inputText id="endTime" value="#{availabilityController.selectedAvailability.endTime}">
                                <f:convertDateTime pattern="HH:mm" />
                         		<f:converter converterId="timeConverter" />
                            </h:inputText>
                            <h:message for="endTime" styleClass="error-message" />
                        </div>
                        
                        <div class="form-group">
                            <h:outputLabel for="totalSlots" styleClass="required" value="Total Slots:" />
                            <h:inputText id="totalSlots" value="#{availabilityController.selectedAvailability.totalSlots}"
                            				onkeypress="return validateNumberInput(event)" />
						        <f:validateLongRange minimum="1" maximum="1000" />
                            <h:message for="totalSlots" styleClass="error-message" />
                        </div>
                    </div>
                </div>

                <!-- Date Selection (Non-recurring) -->
                <div class="full-width">
                    <div class="date-container">
                        <div class="form-group">
                            <h:outputLabel for="date" styleClass="required" value="Available Date:" />
                            <h:inputText id="date" value="#{availabilityController.selectedAvailability.availableDate}">
                                <f:convertDateTime pattern="yyyy-MM-dd" />
                            </h:inputText>
                            <h:message for="date" styleClass="error-message" />
                        </div>
                    </div>
                </div>

                <!-- Notes -->
                <div class="form-group full-width">
                    <h:outputLabel for="notes" value="Notes:" />
                    <h:inputTextarea id="notes" 
                                    value="#{availabilityController.selectedAvailability.notes}" 
                                    style="width: 100%;" />
                </div>
                
                <!-- Form Actions -->
                <div class="form-actions">
                    <h:commandButton value="Update" 
                                   action="#{availabilityController.updateAvailability}" 
                                   styleClass="action-button btn-blue"
                                   onclick="showUpdating()"/>
                    <h:commandButton value="Discard" 
                                   action="#{availabilityController.resetUpdateForm}" 
                                   immediate="true" 
                                   styleClass="action-button btn-secondary" />
                    <h:commandButton value="Back" 
                                   action="listAvailabilityByDate?faces-redirect=true" 
                                   immediate="true" 
                                   styleClass="action-button btn-secondary" />
                </div>
            </div>
        </h:form>
    </div>

    <!-- Footer -->
    <jsp:include page="/footer/Footer.jsp" />

    <script>
        document.addEventListener("DOMContentLoaded", function() {
            // Set input types for better mobile experience
            const dateInput = document.querySelector("#availabilityForm\\:date");
            if (dateInput) {
                dateInput.setAttribute("type", "date");
                const today = new Date().toISOString().split("T")[0];
                dateInput.setAttribute("min", today);
            }
            
            const startTime = document.querySelector("#availabilityForm\\:startTime");
            const endTime = document.querySelector("#availabilityForm\\:endTime");
            if (startTime) startTime.setAttribute("type", "time");
            if (endTime) endTime.setAttribute("type", "time");
            
            const totalSlots = document.querySelector("#availabilityForm\\:totalSlots");
            if (totalSlots) totalSlots.setAttribute("type", "number");
            
            // Check if there are validation errors to hide the loading overlay
            if (document.querySelector(".error-message")) {
                hideLoading();
            }
        });

        function showUpdating() {
            document.getElementById("updatingOverlay").style.display = "flex";
            document.getElementById("availabilityForm").classList.add("form-disabled");
        }

        // Function to hide updating overlay
        function hideUpdating() {
            document.getElementById("updatingOverlay").style.display = "none";
            document.getElementById("availabilityForm").classList.remove("form-disabled");
        }
        
    </script>
</f:view>
</body>
</html>
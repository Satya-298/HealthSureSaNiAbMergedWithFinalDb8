<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Add Doctor Availability</title>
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
        
        /* Recurring + Slot Type Row */
        .recurring-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
            margin-bottom: 1rem;
        }
        
        .recurring-container {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .recurring-label {
            display: flex;
            align-items: center;
            white-space: nowrap;
            margin-right: 1rem;
        }
        
        .radio-group {
            display: flex;
            gap: 1rem;
        }
        
        .radio-option {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .radio-option input {
            width: auto;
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
        .action-button.btn-secondary {
            background-color: #6b7280;
            color: white;
            transition: background-color 0.3s ease;
        }
        
        .action-button.btn-secondary:hover {
            background-color: #4b5563;
            color: white;
        }
        
        /* Weekdays Checkbox Styling */
        .weekdays-container {
            grid-column: span 3;
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-bottom: 1rem;
        }
        
        .weekdays-checkboxes {
            display: flex;
            justify-content: center;
            margin-top: 0.5rem;
            width: 100%;
        }
        
        .weekday-options {
            display: flex;
            gap: 2rem;
            flex-wrap: wrap;
            justify-content: center;
            padding: 0.5rem 0;
        }
        
        .weekday-options .ui-selectmanycheckbox label {
            font-size: 1.1rem;
            margin-left: 0.75rem;
            display: inline-flex;
            align-items: center;
        }
        
        .weekday-options .ui-selectmanycheckbox .ui-chkbox-box {
            width: 1.2em;
            height: 1.2em;
            transform: scale(1.2);
        }
        
        .weekday-options .ui-selectmanycheckbox .ui-chkbox-box .ui-chkbox-icon {
            font-size: 1em;
        }
        
        /* Healthcare Timing Notes */
		.healthcare-timing {
		    background-color: #f0f7ff;
		    border-left: 4px solid #3b82f6;
		    padding: 1rem;
		    margin-bottom: 1.5rem;
		    border-radius: 0 8px 8px 0;
		}
		
		.healthcare-timing h4 {
		    color: #1e40af;
		    margin-top: 0;
		    margin-bottom: 0.5rem;
		    font-size: 1.1rem;
		}
		
		.healthcare-timing ul {
		    margin: 0.5rem 0 0 0;
		    padding-left: 1.5rem;
		}
		
		.healthcare-timing li {
		    margin-bottom: 0.25rem;
		    color: #374151;
		}
		        
        /* Error Message Styling */
        .error-message {
            color: #dc3545;
            font-size: 0.875rem;
            margin-top: 0.25rem;
            margin-left: 10px;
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
        }
        
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        /* Success Notification */
        .notification {
            position: fixed;
            top: 20px;
            left: 50%;
            transform: translateX(-50%);
            background-color: #4CAF50;
            color: white;
            padding: 15px 25px;
            border-radius: 4px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            z-index: 10000;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: slideIn 0.5s, fadeOut 0.5s 2.5s forwards;
        }
        
        @keyframes slideIn {
            from { top: -50px; opacity: 0; }
            to { top: 20px; opacity: 1; }
        }
        
        @keyframes fadeOut {
            from { opacity: 1; }
            to { opacity: 0; }
        }
        
        /* Disabled form during loading */
        .form-disabled {
            opacity: 0.7;
            pointer-events: none;
        }
    </style>
</head>
<body class="center-wrapper">
<f:view>
    <!-- Navigation -->
    <jsp:include page="/navbar/NavProvider.jsp" />

    <!-- Welcome Message -->
    <div class="container-xl">
        <h2 class="welcome-heading">
            Add Doctor Availability
        </h2>
        <p class="subtext">Create new time slots for patient appointments</p>
    </div>

    <!-- Loading Overlay (hidden by default) -->
    <div id="loadingOverlay" class="loading-overlay" style="display: none;">
     <div class="loading-content">
        <div class="loading-spinner"></div>
        <div>Adding...</div>
    </div>
	</div>

    <!-- Success Notification (hidden by default) -->
    <h:panelGroup rendered="#{availabilityController.successFlag}" styleClass="notification" id="successNotification">
        <i class="fas fa-check-circle"></i>
        <span>Availability added successfully!</span>
    </h:panelGroup>

    <!-- Main Form -->
    <div class="container-xl form-container availability-form" id="mainForm">
	    <div class="healthcare-timing">
	        <h4><i class="fas fa-info-circle"></i> Healthcare Facility Timing Information</h4>
	        <p>Please note our standard operating hours when setting your availability:</p>
	        <ul>
	            <li><strong>Opening Time:</strong> 6:00 AM</li>
	            <li><strong>Closing Time:</strong> 10:00 PM</li>
	            <li>All appointment slots must fall within these hours</li>
	        </ul>
	        
	        <h4 style="margin-top: 1rem;"><i class="fas fa-user-md"></i> Doctor Availability Guidelines</h4>
	        <ul>
	            <li>Standard slots are for regular appointments (e.g., 15-30 minute intervals)</li>
	            <li>Adhoc slots are for variable-length appointments (e.g., procedures, consultations)</li>
	            <li>Recurring slots will repeat weekly on selected days</li>
	            <li>Non-recurring slots are for one-time availability</li>
	            <li>Please ensure your end time is at least 30 minutes after start time</li>
	        </ul>
	    </div>
        <h:form id="availabilityForm">
        
<%--         <h:messages globalOnly="true" style="color:red; margin:10px 0; list-style-type:none; padding-left:0;" layout="list" />
 --%>            
            <div class="form-grid">
                <div class="form-group">
                    <h:outputLabel for="availabilityId" value="Availability ID:" />
                    <h:inputText id="availabilityId" value="#{availabilityController.availability.availabilityId}" readonly="true" style="background-color: #f9fafb;" />
                </div>
                
                <div class="form-group">
                    <h:outputLabel for="doctorId" styleClass="required" value="Doctor ID:" />
                    <h:inputText id="doctorId" value="#{availabilityController.doctorId}" />
                    <h:message for="doctorId" styleClass="error-message" />
                </div>
                
                <div class="full-width">
                    <div class="recurring-row">
                        <!-- Recurring Field -->
                        <div class="form-group">
                            <div class="recurring-container">
                                <span class="recurring-label">Do you want recurring slots?</span>
                                <div class="radio-group">
                                    <h:selectOneRadio id="recurring" value="#{availabilityController.availability.recurring}" 
                                        layout="lineDirection" onchange="this.form.submit();">
                                        <f:selectItem itemValue="true" itemLabel="Yes" />
                                        <f:selectItem itemValue="false" itemLabel="No" />
                                    </h:selectOneRadio>
                                </div>
                            </div>
                            <h:message for="recurring" styleClass="error-message" />
                        </div>
                        
                        <div class="form-group">
                            <h:outputLabel for="slotType" styleClass="required" value="Slot Type:" />
                            <h:selectOneMenu id="slotType" value="#{availabilityController.availability.slotType}">
                                <f:selectItem itemValue="" itemLabel="-- Select Slot Type --" />
                                <f:selectItem itemValue="STANDARD" itemLabel="Standard" />
                                <f:selectItem itemValue="ADHOC" itemLabel="Adhoc" />
                            </h:selectOneMenu>
                            <h:message for="slotType" styleClass="error-message" />
                        </div>
                    </div>
                </div>
                
                <div class="full-width">
                    <div class="time-slot-container">
                        <div class="form-group">
						    <h:outputLabel for="startTime" styleClass="required" value="Start Time:" />
						    <h:inputText id="startTime" value="#{availabilityController.availability.startTime}">
						        <f:convertDateTime pattern="HH:mm" />
						        <f:converter converterId="timeConverter" />
						    </h:inputText>
						    <h:message for="startTime" styleClass="error-message" />
						</div>
						
						<div class="form-group">
						    <h:outputLabel for="endTime" styleClass="required" value="End Time:" />
						    <h:inputText id="endTime" value="#{availabilityController.availability.endTime}">
						        <f:convertDateTime pattern="HH:mm" />
						        <f:converter converterId="timeConverter" />
						    </h:inputText>
						    <h:message for="endTime" styleClass="error-message" />
						</div>
                        
						<div class="form-group">
						    <h:outputLabel for="totalSlots" styleClass="required" value="Total Slots:" />
						    <h:inputText id="totalSlots" value="#{availabilityController.availability.totalSlots}" 
						                 onkeypress="return validateNumberInput(event)">
						        <f:validateLongRange minimum="1" maximum="1000" />
						    </h:inputText>
						    <h:message for="totalSlots" styleClass="error-message" />
						</div>   
						                     
                        <!-- Available Date (centered below when recurring is false) -->
                        <h:panelGroup rendered="#{not availabilityController.availability.recurring}">
                            <div class="date-container">
                                <div class="form-group">
                                    <h:outputLabel for="date" styleClass="required" value="Available Date:" />
                                    <h:inputText id="date" value="#{availabilityController.availability.availableDate}">
                                        <f:convertDateTime pattern="yyyy-MM-dd" />
                                    </h:inputText>
                                    <h:message for="date" styleClass="error-message" />
                                </div>
                            </div>
                        </h:panelGroup>
                        
                        <h:panelGroup rendered="#{availabilityController.availability.recurring}" styleClass="weekdays-container">
                            <h:outputLabel value="Available Days:" styleClass="required" />
                            <div class="weekdays-checkboxes">
                                <h:selectManyCheckbox id="weekdays" value="#{availabilityController.selectedWeekdays}" 
                                    layout="lineDirection" styleClass="weekday-options">
                                    <f:selectItem itemValue="MON" itemLabel="Mon" />
                                    <f:selectItem itemValue="TUE" itemLabel="Tue" />
                                    <f:selectItem itemValue="WED" itemLabel="Wed" />
                                    <f:selectItem itemValue="THU" itemLabel="Thu" />
                                    <f:selectItem itemValue="FRI" itemLabel="Fri" />
                                    <f:selectItem itemValue="SAT" itemLabel="Sat" />
                                    <f:selectItem itemValue="SUN" itemLabel="Sun" />
                                </h:selectManyCheckbox>
                            </div>
                            <h:message for="weekdays" styleClass="error-message" />
                        </h:panelGroup>
                    </div>
                </div>
                
                <!-- Notes -->
                <div class="form-group full-width">
                    <h:outputLabel for="notes" value="Notes:" />
                    <h:inputTextarea id="notes" value="#{availabilityController.availability.notes}" style="width: 100%;" />
                </div>
                
                <!-- Form Actions -->
                <div class="form-actions">
                    <h:commandButton value="Add Availability" 
                                   action="#{availabilityController.addAvailability}" 
                                   styleClass="action-button btn-blue"
                                   onclick="showLoading()" />
                    <h:commandButton value="Reset Form" 
                                   action="#{availabilityController.resetForm}" 
                                   immediate="true" 
                                   styleClass="action-button btn-secondary" />
                    <h:commandButton value="Back" 
                                   action="#{availabilityController.resetAddFormBackButton}" 
                                   immediate="true" 
                                   styleClass="action-button btn-secondary" />
                </div>
            </div>
        </h:form>
    </div>

    <!-- Footer -->
    <jsp:include page="/footer/Footer.jsp" />

    <script>
    // Prevent any non-numeric input including decimals
    function validateNumberInput(event) {
        const charCode = (event.which) ? event.which : event.keyCode;
        
        // Allow only numbers (0-9), backspace (8), tab (9), and arrow keys (37-40)
        if (charCode !== 8 && charCode !== 9 && (charCode < 37 || charCode > 40) && 
            (charCode < 48 || charCode > 57)) {
            event.preventDefault();
            return false;
        }
        return true;
    }

    // Validate the total slots input on blur
    function validateTotalSlots() {
        const totalSlotsInput = document.querySelector("#availabilityForm\\:totalSlots");
        if (totalSlotsInput) {
            let value = totalSlotsInput.value;
            
            // Remove any non-numeric characters
            value = value.replace(/[^0-9]/g, '');
            
            // Ensure value is between 1-1000
            if (value === '') {
                value = '1'; // Default to minimum value
            } else {
                const numValue = parseInt(value);
                if (numValue < 1) {
                    value = '1';
                } else if (numValue > 1000) {
                    value = '1000';
                }
            }
            
            totalSlotsInput.value = value;
        }
    }

    // Show loading only if form is valid
    function showLoading() {
        const totalSlotsInput = document.querySelector("#availabilityForm\\:totalSlots");
        if (totalSlotsInput) {
            const value = parseInt(totalSlotsInput.value);
            if (isNaN(value) || value < 1 || value > 1000) {
                alert("Total slots must be a whole number between 1 and 1000");
                return false;
            }
        }
        
        document.getElementById("loadingOverlay").style.display = "flex";
        document.getElementById("mainForm").classList.add("form-disabled");
        return true;
    }

    function hideLoading() {
        document.getElementById("loadingOverlay").style.display = "none";
        document.getElementById("mainForm").classList.remove("form-disabled");
    }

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
        if (totalSlots) {
            totalSlots.setAttribute("type", "number");
            totalSlots.setAttribute("min", "1");
            totalSlots.setAttribute("max", "1000");
            totalSlots.setAttribute("step", "1");
            
            // Prevent paste of non-numeric values
            totalSlots.addEventListener("paste", function(e) {
                e.preventDefault();
                alert("Please enter numbers only (1-1000)");
            });
            
            // Validate on blur
            totalSlots.addEventListener("blur", validateTotalSlots);
        }
        
        // Check if there are validation errors to hide the loading overlay
        if (document.querySelector(".error-message")) {
            hideLoading();
        }
        
        // Auto-hide success notification after 3 seconds
        const successNotification = document.getElementById("successNotification");
        if (successNotification) {
            setTimeout(() => {
                successNotification.style.display = 'none';
            }, 3000);
        }
    });

    // Handle AJAX responses to hide loading on validation errors
    if (window.jsf) {
        jsf.ajax.addOnEvent(function(data) {
            if (data.status === "complete") {
                // Check if there are validation errors
                if (document.querySelector(".error-message")) {
                    hideLoading();
                }
            }
        });
    }
</script>
</f:view>
</body>
</html>
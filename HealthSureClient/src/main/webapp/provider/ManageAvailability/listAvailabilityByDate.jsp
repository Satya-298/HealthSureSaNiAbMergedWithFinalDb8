<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>

<html>
<head>
    <title>Doctor Availability Search</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        body {
            background-color: #f3f4f6;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .content-container {
            padding: 24px;
            max-width: 1200px;
            margin: 0 auto;
        }
        .form-container {
            background: white;
            padding: 60px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
        }
        h2 {
            text-align: center;
            color: #1d4ed8;
            margin-bottom: 24px;
        }
        .search-fields {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
            margin-bottom: 20px;
        }
        .search-field {
            display: flex;
            flex-direction: column;
            min-width: 200px;
        }
        label {
            font-weight: bold;
            margin-bottom: 6px;
        }
        input[type="date"], input[type="text"] {
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }
        .button-group {
            margin-top: 16px;
            display: flex;
            gap: 12px;
            justify-content: center;
        }
        .btn {
            padding: 10px 16px;
            border-radius: 6px;
            border: none;
            font-weight: bold;
            cursor: pointer;
        }
        .btn-blue {
            background-color: #2563eb;
            color: white;
        }
        .btn-blue:hover {
            background-color: #1e40af;
        }
        .btn-gray {
            background-color: #6b7280;
            color: white;
        }
        .btn-gray:hover {
            background-color: #374151;
        }
        .error {
            color: red;
            margin-top: 4px;
            font-size: 13px;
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
	
        .table-wrapper {
            overflow-x: auto;
            margin-top: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            text-align: center;
            background-color: white;
        }
        th, td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            white-space: nowrap;
        }
        th {
            background-color: #f9fafb;
            color: #2563eb;
        }
        .sort-header {
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .sort-icons {
            display: inline-flex;
            flex-direction: column;
            margin-left: 5px;
        }
        .sort-icon {
            font-size: 0.7em;
            line-height: 1;
            cursor: pointer;
        }
        .sort-icon:hover {
            color: #007bff;
        }
        .pagination-panel {
            margin-top: 24px;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 12px;
        }
        .message {
            text-align: center;
            color: red;
            margin-top: 16px;
        }
        .btn-update {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }
        .btn-update:hover {
            background-color: #218838;
        }
        
        .btn-activate {
            background-color: #17a2b8;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }
        
        .btn-activate:hover {
            background-color: #138496;
        }
        
        .btn-deactivate {
            background-color: #ffc107;
            color: #212529;
            border: none;
            padding: 5px 10px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            margin-left: 5px;
        }
        
        .btn-deactivate:hover {
            background-color: #e0a800;
        }
        
        .status-active {
            color: #28a745;
            font-weight: bold;
        }
        
        .status-inactive {
            color: #dc3545;
            font-weight: bold;
        }
        
        .total-records {
            display: block;
            text-align: right;
            margin-bottom: 10px;
            font-weight: bold;
            color: #1d4ed8;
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
            border: 8px solid #f3f3f3;
            border-top: 8px solid #3498db;
            border-radius: 50%;
            width: 30px;
            height: 30px;
            animation: spin 1s linear infinite;
            margin: 0 auto 15px;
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
        
        /* Notification System */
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
            animation: slideIn 0.5s forwards;
        }
        
        .notification.hide {
            animation: fadeOut 0.5s forwards;
        }
        
        .notification i {
            font-size: 1.2rem;
        }
        
        @keyframes slideIn {
            from { top: -50px; opacity: 0; }
            to { top: 20px; opacity: 1; }
        }
        
        @keyframes fadeOut {
            from { opacity: 1; }
            to { opacity: 0; }
        }
    </style>

    <script>
        window.addEventListener('load', function () {
            const calendarInput = document.querySelector("#availabilityForm\\:date");
            if (calendarInput) {
                calendarInput.setAttribute("type", "date");
                const today = new Date().toISOString().split("T")[0];
                calendarInput.setAttribute("min", today);
            }
            
            // Auto-hide success notifications after 3 seconds
            const notifications = document.querySelectorAll(".notification");
            notifications.forEach(notification => {
                setTimeout(() => {
                    notification.classList.add("hide");
                }, 3000);
            });
        });
        
        function showLoading() {
            document.getElementById("loadingOverlay").style.display = "flex";
            document.getElementById("availabilityForm").classList.add("form-disabled");
        }
        
        function hideLoading() {
            document.getElementById("loadingOverlay").style.display = "none";
            document.getElementById("availabilityForm").classList.remove("form-disabled");
        }
        
        function confirmActivate(availabilityId) {
            return confirm("Are you sure you want to activate availability ID: " + availabilityId + "?\n\n" +
                          "Note: You cannot activate availabilities starting within 48 hours from now.");
        }
        
        function confirmDeactivate(availabilityId) {
            return confirm("Are you sure you want to deactivate availability ID: " + availabilityId + "?\n\n" +
                          "This will:\n" +
                          "1. Make the time slot unavailable for new appointments\n" +
                          "2. Not affect existing appointments\n\n" +
                          "Note: You cannot deactivate availabilities starting within 48 hours from now.");
        }
        
        // Handle AJAX responses to hide loading when complete
        if (window.jsf) {
            jsf.ajax.addOnEvent(function(data) {
                if (data.status === "complete") {
                    hideLoading();
                }
            });
        }
    </script>
</head>

<body>
<f:view>
	
    <!-- Success Notifications -->
    <h:panelGroup rendered="#{availabilityController.updateSuccessFlag}" 
                 styleClass="notification" id="updateSuccessNotification">
        <i class="fas fa-check-circle"></i>
        <span>Availability updated successfully!</span>
    </h:panelGroup>
    
    <h:panelGroup rendered="#{availabilityController.activateSuccessFlag}" 
                 styleClass="notification" id="activateSuccessNotification">
        <i class="fas fa-check-circle"></i>
        <span>Availability activated successfully!</span>
    </h:panelGroup>
    
    <h:panelGroup rendered="#{availabilityController.deactivateSuccessFlag}" 
                 styleClass="notification" id="deactivateSuccessNotification">
        <i class="fas fa-check-circle"></i>
        <span>Availability deactivated successfully!</span>
    </h:panelGroup>

    <jsp:include page="/navbar/NavProvider.jsp" />
    
    <div class="content-container">
        <h:form id="availabilityForm" styleClass="form-container">
            <h2>Search Doctor Availability</h2>
            
            <div class="search-fields">
                <div class="search-field">
                    <h:outputLabel for="date" value="Select Date:" />
                    <h:inputText id="date" value="#{availabilityController.selectedDate}">
                        <f:convertDateTime pattern="yyyy-MM-dd" />
                    </h:inputText>
                    <br/>
                    <h:message for="date" styleClass="error" />
                </div>

                <div class="search-field">
                    <h:outputLabel for="doctorId" value="Doctor ID:" />
                    <h:inputText id="doctorId" value="#{availabilityController.doctorId}" />
                    <br/>
                    <h:message for="doctorId" styleClass="error" />
                </div>
            </div>

            <div class="button-group">
                <h:commandButton value="Search" action="#{availabilityController.fetchAvailabilityByDateAndDoctor}" styleClass="btn btn-blue" onclick="showLoading()"/>
                <h:commandButton value="Reset" action="#{availabilityController.resetSearchForm}" styleClass="btn btn-gray" />
                <h:commandButton value="Back" action="#{availabilityController.backButton}" immediate="true" styleClass="btn btn-gray" />
            </div>

		<div class="message-container">
			<h:panelGroup rendered="#{not availabilityController.updateSuccessFlag and 
			                       not availabilityController.activateSuccessFlag and 
			                       not availabilityController.deactivateSuccessFlag}" 
			             styleClass="message">
			    <h:messages globalOnly="true" styleClass="error" />
			</h:panelGroup>
		</div>
		
            <h:panelGroup rendered="#{not empty availabilityController.availabilityByDateList}">
                <div class="table-wrapper">
                    <h:outputText value="Total Records: #{availabilityController.totalRecords}" styleClass="total-records" />
                    <h:dataTable value="#{availabilityController.paginatedList}" var="avail" border="1">
                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Availability ID" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('availabilityId')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'availabilityId' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('availabilityId')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'availabilityId' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.availabilityId}" />
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Doctor" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('doctorName')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'doctorName' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('doctorName')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'doctorName' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.doctor.doctorName}" />
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Specialization" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('specialization')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'specialization' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('specialization')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'specialization' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.doctor.specialization}" />
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Available Date" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('availableDate')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'availableDate' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('availableDate')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'availableDate' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.availableDate}">
                                <f:convertDateTime pattern="dd-MM-yyyy" />
                            </h:outputText>
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Start Time" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('startTime')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'startTime' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('startTime')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'startTime' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.startTime}" >
                                <f:convertDateTime pattern="HH:mm" />
                            </h:outputText>
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="End Time" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('endTime')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'endTime' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('endTime')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'endTime' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.endTime}" >
                                <f:convertDateTime pattern="HH:mm" />
                            </h:outputText>
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Status" />
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.avlStatus}" 
                                       styleClass="#{avail.avlStatus == 'ACTIVE' ? 'status-active' : 'status-inactive'}" />
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Slot Type" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('slotType')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'slotType' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('slotType')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'slotType' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.slotType}" />
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Recurring" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('recurring')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'recurring' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('recurring')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'recurring' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.recurring ? 'Yes' : 'No'}" />
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Total Slots" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('totalSlots')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'totalSlots' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('totalSlots')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'totalSlots' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.totalSlots}" />
                        </h:column>

                        <h:column>
                            <f:facet name="header">
                                <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                                    <h:outputText value="Notes" />
                                    <h:panelGroup styleClass="sort-icons">
                                        <h:commandLink action="#{availabilityController.sortByAsc('notes')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'notes' and availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▲</h:commandLink>
                                        <h:commandLink action="#{availabilityController.sortByDesc('notes')}" 
                                                       rendered="#{!(availabilityController.sortColumn eq 'notes' and not availabilityController.sortAscending)}" 
                                                       styleClass="sort-icon">▼</h:commandLink>
                                    </h:panelGroup>
                                </h:panelGroup>
                            </f:facet>
                            <h:outputText value="#{avail.notes}" />
                        </h:column>
                        
                        <h:column>
                            <f:facet name="header">
                                <h:outputText value="Update" />
                            </f:facet>
                            <h:commandButton value="Update" action="updateAvailability" styleClass="btn-update">
                                <f:setPropertyActionListener target="#{availabilityController.selectedAvailability}" value="#{avail}" />
                            </h:commandButton>
                        </h:column>
                        
                        <h:column>
                            <f:facet name="header">
                                <h:outputText value="Activate" />
                            </f:facet>
                            <h:commandButton value="Activate" 
                                           action="#{availabilityController.activateAvailability}"
                                           styleClass="btn-activate"
                                           onclick="return confirmActivate('#{avail.availabilityId}')"
                                           rendered="#{avail.avlStatus != 'ACTIVE'}">
                                <f:setPropertyActionListener target="#{availabilityController.selectedAvailability}" 
                                                           value="#{avail}" />
                            </h:commandButton>
                            <h:outputText value="Active" rendered="#{avail.avlStatus == 'ACTIVE'}" 
                                       styleClass="status-active" />
                        </h:column>
                        
                        <h:column>
                            <f:facet name="header">
                                <h:outputText value="Deactivate" />
                            </f:facet>
                            <h:commandButton value="Deactivate" 
                                           action="#{availabilityController.deactivateAvailability}"
                                           styleClass="btn-deactivate"
                                           onclick="return confirmDeactivate('#{avail.availabilityId}')"
                                           rendered="#{avail.avlStatus != 'INACTIVE'}">
                                <f:setPropertyActionListener target="#{availabilityController.selectedAvailability}" 
                                                           value="#{avail}" />
                            </h:commandButton>
                            <h:outputText value="Inactive" rendered="#{avail.avlStatus == 'INACTIVE'}" 
                                       styleClass="status-inactive" />
                        </h:column>
                        
                    </h:dataTable>
                </div>

                <!-- Pagination -->
                <h:panelGroup layout="block" styleClass="pagination-panel">
                    <h:commandButton value="First" action="#{availabilityController.goToFirstPage}"
                         disabled="#{availabilityController.currentPage == 1}" />
                    
                    <h:commandButton value="Previous" action="#{availabilityController.previousPage}"
                                     disabled="#{availabilityController.currentPage == 1}" />
                    
                    <h:outputText value="Page #{availabilityController.currentPage} of #{availabilityController.totalPages}" />
                    
                    <h:commandButton value="Next" action="#{availabilityController.nextPage}"
                                     disabled="#{availabilityController.currentPage == availabilityController.totalPages}" />
                    
                    <h:commandButton value="Last" action="#{availabilityController.goToLastPage}"
                                     disabled="#{availabilityController.currentPage == availabilityController.totalPages}" />
                </h:panelGroup>
            </h:panelGroup>

        </h:form>
    </div>
    
    <div id="loadingOverlay" class="loading-overlay" style="display: none;">
        <div class="loading-content">
            <div class="loading-spinner"></div>
            <div>Searching...</div>
        </div>
    </div>
    
    <jsp:include page="/footer/Footer.jsp" />
</f:view>
</body>
</html>
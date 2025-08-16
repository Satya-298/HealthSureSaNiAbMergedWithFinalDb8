<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%> 
<%@ taglib prefix="f" uri="http://java.sun.com/jsf/core" %> 
<%@ taglib prefix="h" uri="http://java.sun.com/jsf/html" %> 
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<f:view> 
<html> 
<head> 
<title>Doctors List</title> 
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css"> 
</head> 
<body class="bg-gray-100 p-6">
    <h2 class="text-2xl font-bold mb-4 text-center text-blue-600">Doctors List</h2>

    <!-- Doctors Table -->
    <div class="overflow-x-auto shadow-lg rounded-lg bg-white p-4">
        <table class="min-w-full border border-gray-300">
            <thead class="bg-blue-500 text-white">
                <tr>
                    <th class="py-2 px-4 border">Provider ID</th>
                    <th class="py-2 px-4 border">Doctor ID</th>
                    <th class="py-2 px-4 border">Name</th>
                    <th class="py-2 px-4 border">Qualification</th>
                    <th class="py-2 px-4 border">Specialization</th>
                    <th class="py-2 px-4 border">Gender</th>
                    <th class="py-2 px-4 border">Type</th>
                    <th class="py-2 px-4 border">Contact</th>
                    <th class="py-2 px-4 border">Address</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="doc" items="${doctorController.doctorList}">
                    <tr class="hover:bg-gray-100">
                        <td class="py-2 px-4 border">${doc.providerId}</td>
                        <td class="py-2 px-4 border">${doc.doctorId}</td>
                        <td class="py-2 px-4 border">${doc.name}</td>
                        <td class="py-2 px-4 border">${doc.qualification}</td>
                        <td class="py-2 px-4 border">${doc.specialization}</td>
                        <td class="py-2 px-4 border">${doc.gender}</td>
                        <td class="py-2 px-4 border">${doc.type}</td>
                        <td class="py-2 px-4 border">${doc.contact}</td>
                        <td class="py-2 px-4 border">${doc.address}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty doctorController.doctorList}">
                    <tr>
                        <td colspan="8" class="text-center py-4 text-gray-500">No doctors found.</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <!-- Back Button -->
    <div class="mt-6 text-center">
        <h:form>
            <h:commandButton value="Back" action="Provider.jsp" 
                             styleClass="bg-gray-500 hover:bg-gray-700 text-white px-4 py-2 rounded" />
        </h:form>
    </div>

</body>
</html>
</f:view>

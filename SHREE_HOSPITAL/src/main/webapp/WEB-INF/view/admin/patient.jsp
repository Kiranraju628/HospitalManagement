
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<%@include file="../component/allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}
</style>
</head>
<body class="admin-portal">
	<c:if test="${ empty adminObj }">
		<c:redirect url="../admin_login.jsp"></c:redirect>
	</c:if>
	<%@include file="navbar.jsp"%>
	<div class="col-md-12">
		<div class="card paint-card">
			<div class="card-body">
				<p class="fs-3 text-center">Patient Details</p>
				<table class="table">
					<thead>
						<tr>
							<th scope="col">Full Name</th>
							<th scope="col">Gender</th>
							<th scope="col">Age</th>
							<th scope="col">Appointment</th>
							<th scope="col">Email</th>
							<th scope="col">Mob No</th>
							<th scope="col">Diseases</th>
							<th scope="col">Doctor Name</th>
							<th scope="col">Address</th>
							<th scope="col">Status</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="ap" items="${appointmentList}">
							<c:set var="d" value="${doctorRepo.findById(ap.doctorId).orElse(null)}" />
							<tr>
								<th>${ap.fullName}</th>
								<td>${ap.gender}</td>
								<td>${ap.age}</td>
								<td>${ap.appoinDate}</td>
								<td>${ap.email}</td>
								<td>${ap.phNo}</td>
								<td>${ap.diseases}</td>
								<td>${d ne null ? d.fullName : 'Unknown'}</td>
								<td>${ap.address}</td>
								<td>${ap.status}</td>
							</tr>
						</c:forEach>


					</tbody>
				</table>

			</div>
		</div>
	</div>
</body>
</html>
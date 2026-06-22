
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Patient</title>
<%@include file="../component/allcss.jsp"%>
</head>
<body class="doctor-portal">
	<c:if test="${empty doctObj }">
		<c:redirect url="../doctor_login.jsp"></c:redirect>
	</c:if>
	<%@include file="navbar.jsp"%>
	<div class="container p-3">
		<div class="row">

			<div class="col-md-12">
				<div class="card paint-card">
					<div class="card-body">
						<p class="fs-3 text-center">Patient Details</p>
						<c:if test="${not empty errorMsg}">
							<p class="fs-4 text-center text-danger">${errorMsg}</p>
							<c:remove var="errorMsg" scope="session" />
						</c:if>
						<c:if test="${not empty succMsg}">
							<p class=" fs-4 text-center text-success">${succMsg}</p>
							<c:remove var="succMsg" scope="session" />
						</c:if>

						<table class="table">
							<thead>
								<tr>
									<th scope="col">Full Name</th>
									<th scope="col">Gender</th>
									<th scope="col">Age</th>
									<th scope="col">Appointment Date</th>
									<th scope="col">Email</th>
									<th scope="col">Mob No</th>
									<th scope="col">Diseases</th>
									<th scope="col">Status</th>
									<th scope="col">Action</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="ap" items="${appointmentList}">
									<tr>
										<th>${ap.fullName}</th>
										<td>${ap.gender}</td>
										<td>${ap.age}</td>
										<td>${ap.appoinDate}</td>
										<td>${ap.email}</td>
										<td>${ap.phNo}</td>
										<td>${ap.diseases}</td>
										<td>${ap.status}</td>
										<td>
											<c:choose>
												<c:when test="${ap.status eq 'Pending'}">
													<a href="comment.jsp?id=${ap.id}" class="btn btn-success btn-sm">Comment</a>
												</c:when>
												<c:otherwise>
													<a href="#" class="btn btn-success btn-sm disabled">Commented</a>
												</c:otherwise>
											</c:choose>
										</td>
									</tr>
								</c:forEach>



							</tbody>
						</table>

					</div>
				</div>
			</div>

		</div>
	</div>



</body>
</html>
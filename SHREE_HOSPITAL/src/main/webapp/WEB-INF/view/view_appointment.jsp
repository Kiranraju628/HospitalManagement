
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>View Appointment</title>
<%@include file="component/allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}

.backImg {
	background: linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)),
		url("img/h1.jpg");
	height: 20vh;
	width: 100%;
	background-size: cover;
	background-repeat: no-repeat;
}
</style>
</head>
<body class="patient-portal">
	<c:if test="${empty userObj }">
		<c:redirect url="user_login.jsp"></c:redirect>
	</c:if>
	<%@include file="component/navbar.jsp"%>

	<div class="container-fulid backImg p-5">
		<p class="text-center fs-2 text-white"></p>
	</div>
	<div class="container p-3">
		<div class="row">
			<div class="col-md-9">
				<div class="card paint-card"> 
					<div class="card-body">
						<p class="fs-4 fw-bold text-center text-info">Appointment
							List</p>
						<table class="table">
							<thead>
								<tr>
									<th scope="col">Full Name</th>
									<th scope="col">Gender</th>
									<th scope="col">Age</th>
									<th scope="col">Appoint Date</th>
									<th scope="col">Diseases</th>
									<th scope="col">Doctor Name</th>
									<th scope="col">Status</th>
									<th scope="col">Action</th>

								</tr>
							</thead>
							<tbody>
								<c:forEach var="ap" items="${appointmentList}">
									<c:set var="d" value="${doctorRepo.findById(ap.doctorId).orElse(null)}" />
									<c:set var="pres" value="${prescriptionRepo.findByAppointmentId(ap.id)}" />
									<c:set var="bill" value="${billRepo.findByAppointmentId(ap.id)}" />
									<tr>
										<th>${ap.fullName}</th>
										<td>${ap.gender}</td>
										<td>${ap.age}</td>
										<td>${ap.appoinDate}</td>
										<td>${ap.diseases}</td>
										<td>${d ne null ? d.fullName : 'Unknown'}</td>
										<td>
											<c:choose>
												<c:when test="${ap.status eq 'Pending'}">
													<span class="badge bg-warning text-dark">Pending</span>
												</c:when>
												<c:otherwise>
													<span class="badge bg-success">${ap.status}</span>
												</c:otherwise>
											</c:choose>
										</td>
										<td>
											<div class="d-flex gap-2">
												<c:if test="${not empty pres}">
													<a href="view_prescription.jsp?appId=${ap.id}" class="btn btn-sm btn-info text-white">View Report</a>
												</c:if>
												<c:if test="${not empty bill}">
													<a href="view_bill.jsp?appId=${ap.id}" class="btn btn-sm btn-primary">
														<c:choose>
															<c:when test="${bill.paymentStatus eq 'Paid'}">
																View Bill (Paid)
															</c:when>
															<c:otherwise>
																Pay Bill ($${bill.totalAmount})
															</c:otherwise>
														</c:choose>
													</a>
												</c:if>
												<c:if test="${ap.status eq 'Pending'}">
													<a href="deleteApp?id=${ap.id}" class="btn btn-sm btn-danger">Cancel</a>
												</c:if>
											</div>
										</td>
									</tr>
								</c:forEach>



							</tbody>
						</table>

					</div>
				</div>
			</div>

			<div class="col-md-3 p-3">
				<img src="img/add.jpg" width="230px" height="300px">
			</div>
		</div>
	</div>


</body>
</html>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Billing Reports</title>
<%@include file="../component/allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}
</style>
</head>
<body class="admin-portal">
	<c:if test="${empty adminObj}">
		<c:redirect url="../admin_login.jsp"></c:redirect>
	</c:if>
	<%@include file="navbar.jsp"%>

	<div class="container-fluid p-4">
		<!-- Summary Dashboard for Billings -->
		<div class="row mb-4">
			<c:set var="totalCollected" value="0.0" />
			<c:set var="totalPending" value="0.0" />
			<c:set var="totalCount" value="0" />
			<c:set var="paidCount" value="0" />
			
			<c:forEach var="b" items="${billList}">
				<c:set var="totalCount" value="${totalCount + 1}" />
				<c:choose>
					<c:when test="${b.paymentStatus eq 'Paid'}">
						<c:set var="totalCollected" value="${totalCollected + b.totalAmount}" />
						<c:set var="paidCount" value="${paidCount + 1}" />
					</c:when>
					<c:otherwise>
						<c:set var="totalPending" value="${totalPending + b.totalAmount}" />
					</c:otherwise>
				</c:choose>
			</c:forEach>
			
			<div class="col-md-3">
				<div class="card paint-card bg-info text-white text-center p-3">
					<i class="fas fa-file-invoice-dollar fa-2x mb-2"></i>
					<h5>Total Bills Generated</h5>
					<h3>${totalCount}</h3>
				</div>
			</div>
			<div class="col-md-3">
				<div class="card paint-card bg-success text-white text-center p-3">
					<i class="fas fa-check-circle fa-2x mb-2"></i>
					<h5>Paid Bills</h5>
					<h3>${paidCount}</h3>
				</div>
			</div>
			<div class="col-md-3">
				<div class="card paint-card bg-primary text-white text-center p-3">
					<i class="fas fa-hand-holding-usd fa-2x mb-2"></i>
					<h5>Total Collected Income</h5>
					<h3>$${totalCollected}</h3>
				</div>
			</div>
			<div class="col-md-3">
				<div class="card paint-card bg-warning text-dark text-center p-3">
					<i class="fas fa-clock fa-2x mb-2"></i>
					<h5>Outstanding Receivables</h5>
					<h3>$${totalPending}</h3>
				</div>
			</div>
		</div>

		<div class="row">
			<div class="col-md-12">
				<div class="card paint-card">
					<div class="card-body">
						<p class="fs-3 text-center text-info fw-bold">Billing Reports</p>
						<div class="table-responsive">
							<table class="table table-striped align-middle">
								<thead>
									<tr>
										<th scope="col">Patient Name</th>
										<th scope="col">Appointment ID</th>
										<th scope="col">Diseases</th>
										<th scope="col">Consultation Fee</th>
										<th scope="col">Medicine Cost</th>
										<th scope="col">Treatment Cost</th>
										<th scope="col">Total Amount</th>
										<th scope="col">Status</th>
										<th scope="col">Date</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="b" items="${billList}">
										<c:set var="patient" value="${userRepo.findById(b.patientId).orElse(null)}" />
										<c:set var="appointment" value="${appointmentRepo.findById(b.appointmentId).orElse(null)}" />
										<tr>
											<th class="text-dark">${patient ne null ? patient.fullName : 'Unknown Patient'}</th>
											<td>#${b.appointmentId}</td>
											<td>${appointment ne null ? appointment.diseases : 'N/A'}</td>
											<td>$${b.doctorFee}</td>
											<td>$${b.medicineCost}</td>
											<td>$${b.treatmentCost}</td>
											<td class="fw-bold text-info">$${b.totalAmount}</td>
											<td>
												<c:choose>
													<c:when test="${b.paymentStatus eq 'Paid'}">
														<span class="badge bg-success">Paid</span>
													</c:when>
													<c:otherwise>
														<span class="badge bg-warning text-dark">Pending</span>
													</c:otherwise>
												</c:choose>
											</td>
											<td>${b.date}</td>
										</tr>
									</c:forEach>
									<c:if test="${empty billList}">
										<tr>
											<td colspan="9" class="text-center text-muted py-4">No bills recorded in the system yet.</td>
										</tr>
									</c:if>
								</tbody>
							</table>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>

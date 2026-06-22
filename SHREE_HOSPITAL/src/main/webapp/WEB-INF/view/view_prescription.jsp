<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Prescription Report</title>
<%@include file="component/allcss.jsp"%>
<style type="text/css">
.prescription-card {
	border: 1px solid #dee2e6;
	border-radius: 12px;
	background: #ffffff;
	box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}
.prescription-header {
	border-bottom: 2px solid #0dcaf0;
	padding-bottom: 15px;
}
.rx-symbol {
	font-size: 3rem;
	font-weight: bold;
	color: #0dcaf0;
	font-family: 'Times New Roman', Times, serif;
	line-height: 1;
}
</style>
</head>
<body class="patient-portal">
	<c:if test="${empty userObj}">
		<c:redirect url="user_login.jsp"></c:redirect>
	</c:if>
	<%@include file="component/navbar.jsp"%>

	<div class="container p-5">
		<div class="row">
			<div class="col-md-8 offset-md-2">
				<div class="card prescription-card p-4">
					<div class="prescription-header d-flex justify-content-between align-items-center mb-4">
						<div>
							<h3 class="text-info fw-bold mb-1"><i class="fas fa-clinic-medical"></i> SHREE HOSPITAL</h3>
							<p class="text-muted mb-0 small">123 Health Ave, Wellness City</p>
						</div>
						<div class="text-end">
							<span class="rx-symbol">R<sub>x</sub></span>
						</div>
					</div>

					<c:choose>
						<c:when test="${empty prescription}">
							<div class="alert alert-warning text-center">
								No prescription found for this appointment.
							</div>
						</c:when>
						<c:otherwise>
							<div class="row mb-4">
								<div class="col-sm-6">
									<h6 class="text-muted mb-1">Prescribed By:</h6>
									<p class="fw-bold fs-5 mb-0">Dr. ${doctor.fullName}</p>
									<span class="badge bg-info text-white">${doctor.specialist}</span>
								</div>
								<div class="col-sm-6 text-sm-end mt-3 mt-sm-0">
									<h6 class="text-muted mb-1">Date:</h6>
									<p class="fw-bold mb-0">${prescription.date}</p>
									<p class="text-muted small mb-0">Appointment ID: #${prescription.appointmentId}</p>
								</div>
							</div>

							<div class="table-responsive">
								<table class="table table-bordered table-striped align-middle">
									<thead class="table-info">
										<tr>
											<th>Medicine</th>
											<th>Dosage</th>
											<th>Instructions</th>
										</tr>
									</thead>
									<tbody>
										<tr>
											<td class="fw-bold text-dark">${prescription.medicineName}</td>
											<td>${prescription.dosage}</td>
											<td class="fst-italic text-muted">${prescription.instructions}</td>
										</tr>
									</tbody>
								</table>
							</div>

							<div class="mt-5 border-top pt-3 text-center text-muted small">
								<p>This is a computer-generated prescription and does not require a physical signature.</p>
								<a href="view_appointment.jsp" class="btn btn-outline-info btn-sm mt-2">Back to Appointments</a>
							</div>
						</c:otherwise>
					</c:choose>
				</div>
			</div>
		</div>
	</div>

	<%@include file="component/footer.jsp"%>
</body>
</html>

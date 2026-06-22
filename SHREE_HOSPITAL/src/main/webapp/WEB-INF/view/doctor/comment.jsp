
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}

.backImg {
	background: linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)),
		url("../img/1.jpg");
	height: 20vh;
	width: 100%;
	background-size: cover;
	background-repeat: no-repeat;
}
</style>
<%@include file="../component/allcss.jsp"%>
</head>
<body class="doctor-portal">
	<c:if test="${empty doctObj }">
		<c:redirect url="../doctor_login.jsp"></c:redirect>
	</c:if>


	<%@include file="navbar.jsp"%>
	<div class="container-fulid backImg p-5">
		<p class="text-center fs-2 text-white"></p>
	</div>
	<div class="container p-3">
		<div class="row">

			<div class="col-md-6 offset-md-3">
				<div class="card paint-card login-card-overlay">
					<div class="card-body">
						<p class="text-center fs-4">Patient Comment</p>

						<form class="row" action="../updateStatus" method="post">
							<div class="col-md-6">
								<label>Patient Name</label> <input type="text" readonly
									value="${appointment.fullName}" class="form-control">
							</div>

							<div class="col-md-6">
								<label>Age</label> <input type="text" value="${appointment.age}"
									readonly class="form-control">
							</div>


							<div class="col-md-6">
								<br> <label>Mob No</label> <input type="text" readonly
									value="${appointment.phNo}" class="form-control">
							</div>

							<div class="col-md-6">
								<br> <label>Diseases</label> <input type="text" readonly
									value="${appointment.diseases}" class="form-control">
							</div>

							<div class="col-md-12">
								<br> <label>Comment</label>
								<textarea required name="comm" class="form-control" rows="3"></textarea>
							</div>

							<div class="col-md-12 mt-3">
								<hr>
								<p class="fs-5 fw-bold text-center text-primary">Prescription Details</p>
							</div>

							<div class="col-md-12">
								<label>Medicine Name</label>
								<input type="text" required name="medicineName" class="form-control" placeholder="e.g. Paracetamol, Amoxicillin">
							</div>

							<div class="col-md-6 mt-2">
								<label>Dosage</label>
								<input type="text" required name="dosage" class="form-control" placeholder="e.g. 500mg, 1 tablet twice a day">
							</div>

							<div class="col-md-6 mt-2">
								<label>Instructions</label>
								<input type="text" required name="instructions" class="form-control" placeholder="e.g. Take after meals">
							</div>

							<input type="hidden" name="id" value="${appointment.id}">
							<input type="hidden" name="did" value="${appointment.doctorId}">

							<button class=" mt-4 btn btn-primary col-md-6 offset-md-3">Submit Diagnosis & Bill</button>

						</form>

					</div>
				</div>
			</div>
		</div>
	</div>






</body>
</html>
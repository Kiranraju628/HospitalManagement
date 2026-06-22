<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Bill & Payment</title>
<%@include file="component/allcss.jsp"%>
<style type="text/css">
.bill-card {
	border: 1px solid #dee2e6;
	border-radius: 12px;
	background: #ffffff;
	box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}
.payment-card {
	border-radius: 12px;
	box-shadow: 0 4px 20px rgba(0,0,0,0.08);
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
			<!-- Bill Invoice Column -->
			<div class="col-md-6 mb-4">
				<div class="card bill-card p-4 h-100">
					<h4 class="text-info fw-bold mb-3 border-bottom pb-2"><i class="fas fa-file-invoice-dollar"></i> Bill Invoice</h4>
					
					<c:choose>
						<c:when test="${empty bill}">
							<div class="alert alert-warning text-center">
								No bill details found for this appointment.
							</div>
						</c:when>
						<c:otherwise>
							<div class="row mb-3">
								<div class="col-6">
									<p class="text-muted mb-0">Invoice Date:</p>
									<p class="fw-bold">${bill.date}</p>
								</div>
								<div class="col-6 text-end">
									<p class="text-muted mb-0">Status:</p>
									<c:choose>
										<c:when test="${bill.paymentStatus eq 'Paid'}">
											<span class="badge bg-success fs-6">Paid</span>
										</c:when>
										<c:otherwise>
											<span class="badge bg-warning text-dark fs-6">Pending</span>
										</c:otherwise>
									</c:choose>
								</div>
							</div>

							<div class="table-responsive">
								<table class="table align-middle">
									<thead>
										<tr>
											<th>Description</th>
											<th class="text-end">Amount</th>
										</tr>
									</thead>
									<tbody>
										<tr>
											<td>Doctor Consultation Fee</td>
											<td class="text-end text-dark">$${bill.doctorFee}</td>
										</tr>
										<tr>
											<td>Medicine Cost</td>
											<td class="text-end text-dark">$${bill.medicineCost}</td>
										</tr>
										<tr>
											<td>Treatment & Hospital Charges</td>
											<td class="text-end text-dark">$${bill.treatmentCost}</td>
										</tr>
										<tr class="table-light fw-bold fs-5">
											<td class="text-info">Total Amount</td>
											<td class="text-end text-info">$${bill.totalAmount}</td>
										</tr>
									</tbody>
								</table>
							</div>
							
							<div class="mt-4 text-center">
								<a href="view_appointment.jsp" class="btn btn-outline-secondary btn-sm">Back to Appointments</a>
							</div>
						</c:otherwise>
					</c:choose>
				</div>
			</div>

			<!-- Mock Payment Gateway Column -->
			<div class="col-md-6 mb-4">
				<c:if test="${not empty bill}">
					<div class="card payment-card p-4 h-100 bg-light">
						<h4 class="text-primary fw-bold mb-3 border-bottom pb-2"><i class="fas fa-wallet"></i> Secure Payment Gateway</h4>
						
						<c:choose>
							<c:when test="${bill.paymentStatus eq 'Paid'}">
								<div class="text-center my-auto p-4">
									<i class="fas fa-check-circle text-success" style="font-size: 5rem;"></i>
									<h3 class="text-success fw-bold mt-3">Payment Successful!</h3>
									<p class="text-muted mt-2">Thank you for your payment. Your receipt and account have been updated.</p>
								</div>
							</c:when>
							<c:otherwise>
								<form action="pay_bill" method="post" class="mt-2">
									<input type="hidden" name="billId" value="${bill.id}">
									
									<div class="mb-3">
										<label class="form-label fw-bold">Cardholder Name</label>
										<input type="text" class="form-control" required placeholder="e.g. John Doe">
									</div>
									
									<div class="mb-3">
										<label class="form-label fw-bold">Card Number</label>
										<div class="input-group">
											<span class="input-group-text"><i class="fas fa-credit-card"></i></span>
											<input type="text" maxlength="16" class="form-control" required placeholder="1234 5678 1234 5678">
										</div>
									</div>
									
									<div class="row">
										<div class="col-6 mb-3">
											<label class="form-label fw-bold">Expiry Date</label>
											<input type="text" maxlength="5" class="form-control" required placeholder="MM/YY">
										</div>
										<div class="col-6 mb-3">
											<label class="form-label fw-bold">CVV</label>
											<input type="password" maxlength="3" class="form-control" required placeholder="123">
										</div>
									</div>

									<div class="d-grid mt-4">
										<button type="submit" class="btn btn-primary btn-lg"><i class="fas fa-lock"></i> Pay $${bill.totalAmount}</button>
									</div>
								</form>
							</c:otherwise>
						</c:choose>
					</div>
				</c:if>
			</div>
		</div>
	</div>

	<%@include file="component/footer.jsp"%>
</body>
</html>

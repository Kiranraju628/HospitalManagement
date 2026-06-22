package com.entity;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;
import javax.persistence.Column;

@Entity
@Table(name = "bill")
public class Bill {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id;

	@Column(name = "appointment_id")
	private int appointmentId;

	@Column(name = "patient_id")
	private int patientId;

	@Column(name = "doctor_fee")
	private double doctorFee;

	@Column(name = "medicine_cost")
	private double medicineCost;

	@Column(name = "treatment_cost")
	private double treatmentCost;

	@Column(name = "total_amount")
	private double totalAmount;

	@Column(name = "payment_status")
	private String paymentStatus;

	private String date;

	public Bill() {
		super();
	}

	public Bill(int appointmentId, int patientId, double doctorFee, double medicineCost, double treatmentCost,
			double totalAmount, String paymentStatus, String date) {
		super();
		this.appointmentId = appointmentId;
		this.patientId = patientId;
		this.doctorFee = doctorFee;
		this.medicineCost = medicineCost;
		this.treatmentCost = treatmentCost;
		this.totalAmount = totalAmount;
		this.paymentStatus = paymentStatus;
		this.date = date;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getAppointmentId() {
		return appointmentId;
	}

	public void setAppointmentId(int appointmentId) {
		this.appointmentId = appointmentId;
	}

	public int getPatientId() {
		return patientId;
	}

	public void setPatientId(int patientId) {
		this.patientId = patientId;
	}

	public double getDoctorFee() {
		return doctorFee;
	}

	public void setDoctorFee(double doctorFee) {
		this.doctorFee = doctorFee;
	}

	public double getMedicineCost() {
		return medicineCost;
	}

	public void setMedicineCost(double medicineCost) {
		this.medicineCost = medicineCost;
	}

	public double getTreatmentCost() {
		return treatmentCost;
	}

	public void setTreatmentCost(double treatmentCost) {
		this.treatmentCost = treatmentCost;
	}

	public double getTotalAmount() {
		return totalAmount;
	}

	public void setTotalAmount(double totalAmount) {
		this.totalAmount = totalAmount;
	}

	public String getPaymentStatus() {
		return paymentStatus;
	}

	public void setPaymentStatus(String paymentStatus) {
		this.paymentStatus = paymentStatus;
	}

	public String getDate() {
		return date;
	}

	public void setDate(String date) {
		this.date = date;
	}
}

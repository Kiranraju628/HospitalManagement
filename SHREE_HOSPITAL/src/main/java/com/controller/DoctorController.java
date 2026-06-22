package com.controller;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.Doctor;
import com.entity.Specalist;
import com.entity.Appointment;
import com.entity.Prescription;
import com.entity.Bill;
import com.repository.DoctorRepository;
import com.repository.SpecialistRepository;
import com.repository.AppointmentRepository;
import com.repository.PrescriptionRepository;
import com.repository.BillRepository;

@Controller
public class DoctorController {

	@Autowired
	private DoctorRepository doctorRepository;

	@Autowired
	private SpecialistRepository specialistRepository;

	@Autowired
	private AppointmentRepository appointmentRepository;

	@Autowired
	private PrescriptionRepository prescriptionRepository;

	@Autowired
	private BillRepository billRepository;

	@PostMapping("/doctorLogin")
	public String doctorLogin(@RequestParam("email") String email, @RequestParam("password") String password,
			HttpSession session) {
		Doctor d = doctorRepository.findByEmailAndPassword(email, password);
		if (d != null) {
			session.setAttribute("doctObj", d);
			return "redirect:/doctor/index";
		} else {
			session.setAttribute("errorMsg", "Invalid email or password");
			return "redirect:/doctor_login";
		}
	}

	@GetMapping("/doctorLogout")
	public String doctorLogout(HttpSession session) {
		session.removeAttribute("doctObj");
		session.setAttribute("succMsg", "Logout Successfully");
		return "redirect:/doctor_login";
	}

	@GetMapping({"/doctor/index", "/doctor/index.jsp", "/doctor/"})
	public String doctorIndex(Model model, HttpSession session) {
		Doctor d = (Doctor) session.getAttribute("doctObj");
		if (d == null) {
			return "redirect:/doctor_login";
		}
		model.addAttribute("doctorCount", doctorRepository.count());
		model.addAttribute("appointmentCount", appointmentRepository.countByDoctorId(d.getId()));
		return "doctor/index";
	}

	@GetMapping({"/doctor/patient", "/doctor/patient.jsp"})
	public String doctorPatientPage(Model model, HttpSession session) {
		Doctor d = (Doctor) session.getAttribute("doctObj");
		if (d == null) {
			return "redirect:/doctor_login";
		}
		List<Appointment> list = appointmentRepository.findByDoctorId(d.getId());
		model.addAttribute("appointmentList", list);
		return "doctor/patient";
	}

	@GetMapping({"/doctor/edit_profile", "/doctor/edit_profile.jsp"})
	public String doctorEditProfilePage(Model model, HttpSession session) {
		Doctor d = (Doctor) session.getAttribute("doctObj");
		if (d == null) {
			return "redirect:/doctor_login";
		}
		List<Specalist> specialists = specialistRepository.findAll();
		model.addAttribute("specialists", specialists);
		return "doctor/edit_profile";
	}

	@PostMapping("/doctorUpdateProfile")
	public String doctorUpdateProfile(@RequestParam("id") int id, @RequestParam("fullname") String fullName,
			@RequestParam("dob") String dob, @RequestParam("qualification") String qualification,
			@RequestParam("spec") String specialist, @RequestParam("email") String email,
			@RequestParam("mobno") String mobNo, HttpSession session) {
		Doctor sessionDoc = (Doctor) session.getAttribute("doctObj");
		if (sessionDoc == null) {
			return "redirect:/doctor_login";
		}
		try {
			Optional<Doctor> opt = doctorRepository.findById(id);
			if (opt.isPresent()) {
				Doctor d = opt.get();
				d.setFullName(fullName);
				d.setDob(dob);
				d.setQualification(qualification);
				d.setSpecialist(specialist);
				d.setEmail(email);
				d.setMobNo(mobNo);
				doctorRepository.save(d);
				session.setAttribute("doctObj", d);
				session.setAttribute("succMsgd", "Profile Updated Successfully");
			}
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("errorMsgd", "Something went wrong on server");
		}
		return "redirect:/doctor/edit_profile";
	}

	@PostMapping("/doctChangePassword")
	public String doctChangePassword(@RequestParam("newPassword") String newPassword,
			@RequestParam("oldPassword") String oldPassword, @RequestParam("uid") int uid, HttpSession session) {
		Doctor sessionDoc = (Doctor) session.getAttribute("doctObj");
		if (sessionDoc == null) {
			return "redirect:/doctor_login";
		}
		Optional<Doctor> opt = doctorRepository.findById(uid);
		if (opt.isPresent()) {
			Doctor d = opt.get();
			if (d.getPassword().equals(oldPassword)) {
				d.setPassword(newPassword);
				doctorRepository.save(d);
				session.setAttribute("succMsg", "Password Changed Successfully");
			} else {
				session.setAttribute("errorMsg", "Old password incorrect");
			}
		}
		return "redirect:/doctor/edit_profile";
	}

	@GetMapping({"/doctor/comment", "/doctor/comment.jsp"})
	public String doctorCommentPage(@RequestParam("id") int id, Model model, HttpSession session) {
		if (session.getAttribute("doctObj") == null) {
			return "redirect:/doctor_login";
		}
		Optional<Appointment> ap = appointmentRepository.findById(id);
		ap.ifPresent(appointment -> model.addAttribute("appointment", appointment));
		return "doctor/comment";
	}

	@PostMapping("/updateStatus")
	public String updateStatus(@RequestParam("id") int id, @RequestParam("did") int doctorId,
			@RequestParam("comm") String comment, @RequestParam("medicineName") String medicineName,
			@RequestParam("dosage") String dosage, @RequestParam("instructions") String instructions,
			HttpSession session) {
		if (session.getAttribute("doctObj") == null) {
			return "redirect:/doctor_login";
		}
		try {
			Optional<Appointment> opt = appointmentRepository.findById(id);
			if (opt.isPresent()) {
				Appointment ap = opt.get();
				ap.setStatus(comment);
				appointmentRepository.save(ap);

				// Create Prescription record
				Prescription p = new Prescription(
						id,
						ap.getUserId(),
						doctorId,
						medicineName,
						dosage,
						instructions,
						LocalDate.now().toString()
				);
				prescriptionRepository.save(p);

				// Generate Bill record
				double docFee = 50.0;
				double medCost = 30.0;
				double treatCost = 40.0;
				double total = docFee + medCost + treatCost;

				Bill b = new Bill(
						id,
						ap.getUserId(),
						docFee,
						medCost,
						treatCost,
						total,
						"Pending",
						LocalDate.now().toString()
				);
				billRepository.save(b);

				session.setAttribute("succMsg", "Prescription & Comment Submitted Successfully");
			}
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("errorMsg", "Something went wrong on server");
		}
		return "redirect:/doctor/patient";
	}
}

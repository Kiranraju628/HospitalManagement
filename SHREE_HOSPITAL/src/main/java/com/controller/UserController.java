package com.controller;

import java.util.List;
import java.util.Optional;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.User;
import com.entity.Appointment;
import com.entity.Doctor;
import com.entity.Prescription;
import com.entity.Bill;
import com.repository.UserRepository;
import com.repository.AppointmentRepository;
import com.repository.DoctorRepository;
import com.repository.PrescriptionRepository;
import com.repository.BillRepository;

@Controller
public class UserController {

	@Autowired
	private UserRepository userRepository;

	@Autowired
	private AppointmentRepository appointmentRepository;

	@Autowired
	private DoctorRepository doctorRepository;

	@Autowired
	private PrescriptionRepository prescriptionRepository;

	@Autowired
	private BillRepository billRepository;

	@PostMapping("/user_register")
	public String userRegister(@RequestParam("fullname") String fullName, @RequestParam("email") String email,
			@RequestParam("password") String password, HttpSession session) {
		try {
			User existing = userRepository.findByEmail(email);
			if (existing != null) {
				session.setAttribute("errorMsg", "Email address already registered");
				return "redirect:/signup";
			}
			User u = new User(fullName, email, password);
			userRepository.save(u);
			session.setAttribute("sucMsg", "Registered Successfully");
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("errorMsg", "Something went wrong on server");
		}
		return "redirect:/signup";
	}

	@PostMapping("/userLogin")
	public String userLogin(@RequestParam("email") String email, @RequestParam("password") String password,
			HttpSession session) {
		User u = userRepository.findByEmailAndPassword(email, password);
		if (u != null) {
			session.setAttribute("userObj", u);
			return "redirect:/index";
		} else {
			session.setAttribute("errorMsg", "Invalid email or password");
			return "redirect:/user_login";
		}
	}

	@GetMapping("/userLogout")
	public String userLogout(HttpSession session) {
		session.removeAttribute("userObj");
		session.setAttribute("succMsg", "Logout Successfully");
		return "redirect:/user_login";
	}

	@PostMapping("/userChangePassword")
	public String userChangePassword(@RequestParam("newPassword") String newPassword,
			@RequestParam("oldPassword") String oldPassword, @RequestParam("uid") int uid, HttpSession session) {
		Optional<User> opt = userRepository.findById(uid);
		if (opt.isPresent()) {
			User u = opt.get();
			if (u.getPassword().equals(oldPassword)) {
				u.setPassword(newPassword);
				userRepository.save(u);
				session.setAttribute("succMsg", "Password Changed Successfully");
			} else {
				session.setAttribute("errorMsg", "Old password incorrect");
			}
		} else {
			session.setAttribute("errorMsg", "User not found");
		}
		return "redirect:/change_password.jsp";
	}

	@GetMapping({"/user_appointment", "/user_appointment.jsp"})
	public String userAppointmentPage(Model model, HttpSession session) {
		if (session.getAttribute("userObj") == null) {
			return "redirect:/user_login";
		}
		List<Doctor> doctors = doctorRepository.findAll();
		model.addAttribute("doctorsList", doctors);
		return "user_appointment";
	}

	@PostMapping("/appAppointment")
	public String appAppointment(Appointment ap, HttpSession session) {
		User u = (User) session.getAttribute("userObj");
		if (u == null) {
			return "redirect:/user_login";
		}
		ap.setUserId(u.getId());
		ap.setStatus("Pending");
		appointmentRepository.save(ap);
		session.setAttribute("succMsg", "Appointment booked successfully");
		return "redirect:/user_appointment";
	}

	@GetMapping({"/view_appointment", "/view_appointment.jsp"})
	public String viewAppointmentPage(Model model, HttpSession session) {
		User u = (User) session.getAttribute("userObj");
		if (u == null) {
			return "redirect:/user_login";
		}
		List<Appointment> list = appointmentRepository.findByUserId(u.getId());
		model.addAttribute("appointmentList", list);
		model.addAttribute("doctorRepo", doctorRepository);
		model.addAttribute("prescriptionRepo", prescriptionRepository);
		model.addAttribute("billRepo", billRepository);
		return "view_appointment";
	}

	@GetMapping("/deleteApp")
	public String deleteApp(@RequestParam("id") int id, HttpSession session) {
		try {
			appointmentRepository.deleteById(id);
			session.setAttribute("succMsg", "Appointment canceled successfully");
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("errorMsg", "Something went wrong on server");
		}
		return "redirect:/view_appointment";
	}

	@GetMapping({"/view_prescription", "/view_prescription.jsp"})
	public String viewPrescription(@RequestParam("appId") int appId, Model model, HttpSession session) {
		if (session.getAttribute("userObj") == null) {
			return "redirect:/user_login";
		}
		Prescription p = prescriptionRepository.findByAppointmentId(appId);
		model.addAttribute("prescription", p);
		if (p != null) {
			Optional<Doctor> d = doctorRepository.findById(p.getDoctorId());
			d.ifPresent(doctor -> model.addAttribute("doctor", doctor));
		}
		return "view_prescription";
	}

	@GetMapping({"/view_bill", "/view_bill.jsp"})
	public String viewBill(@RequestParam("appId") int appId, Model model, HttpSession session) {
		if (session.getAttribute("userObj") == null) {
			return "redirect:/user_login";
		}
		Bill b = billRepository.findByAppointmentId(appId);
		model.addAttribute("bill", b);
		return "view_bill";
	}

	@PostMapping("/pay_bill")
	public String payBill(@RequestParam("billId") int billId, HttpSession session) {
		if (session.getAttribute("userObj") == null) {
			return "redirect:/user_login";
		}
		Optional<Bill> opt = billRepository.findById(billId);
		if (opt.isPresent()) {
			Bill b = opt.get();
			b.setPaymentStatus("Paid");
			billRepository.save(b);
			session.setAttribute("succMsg", "Bill Paid Successfully");
		}
		return "redirect:/view_appointment";
	}
}

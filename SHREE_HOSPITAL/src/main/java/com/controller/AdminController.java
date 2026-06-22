package com.controller;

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
import com.entity.User;
import com.entity.Appointment;
import com.entity.Bill;
import com.repository.DoctorRepository;
import com.repository.SpecialistRepository;
import com.repository.UserRepository;
import com.repository.AppointmentRepository;
import com.repository.BillRepository;

@Controller
public class AdminController {

	@Autowired
	private DoctorRepository doctorRepository;

	@Autowired
	private SpecialistRepository specialistRepository;

	@Autowired
	private UserRepository userRepository;

	@Autowired
	private AppointmentRepository appointmentRepository;

	@Autowired
	private BillRepository billRepository;

	@PostMapping("/adminLogin")
	public String adminLogin(@RequestParam("email") String email, @RequestParam("password") String password,
			HttpSession session) {
		if ("admin@gmail.com".equals(email) && "admin".equals(password)) {
			session.setAttribute("adminObj", new User());
			return "redirect:/admin/index";
		} else {
			session.setAttribute("errorMsg", "Invalid email or password");
			return "redirect:/admin_login";
		}
	}

	@GetMapping("/adminLogout")
	public String adminLogout(HttpSession session) {
		session.removeAttribute("adminObj");
		session.setAttribute("succMsg", "Logout Successfully");
		return "redirect:/admin_login";
	}

	@GetMapping({"/admin/index", "/admin/index.jsp", "/admin/"})
	public String adminIndex(Model model, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
		}
		model.addAttribute("doctorCount", doctorRepository.count());
		model.addAttribute("userCount", userRepository.count());
		model.addAttribute("appointmentCount", appointmentRepository.count());
		model.addAttribute("specialistCount", specialistRepository.count());
		
		// Billing totals
		List<Bill> bills = billRepository.findAll();
		double totalIncome = bills.stream()
				.filter(b -> "Paid".equalsIgnoreCase(b.getPaymentStatus()))
				.mapToDouble(Bill::getTotalAmount)
				.sum();
		model.addAttribute("totalIncome", totalIncome);
		model.addAttribute("totalBills", bills.size());
		
		return "admin/index";
	}

	@PostMapping("/addSpecialist")
	public String addSpecialist(@RequestParam("specName") String specName, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
		}
		try {
			Specalist s = new Specalist();
			s.setSpecialistName(specName);
			specialistRepository.save(s);
			session.setAttribute("succMsg", "Specialist added successfully");
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("errorMsg", "Something went wrong on server");
		}
		return "redirect:/admin/index";
	}

	@GetMapping({"/admin/doctor", "/admin/doctor.jsp"})
	public String adminDoctorPage(Model model, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
		}
		List<Specalist> specialists = specialistRepository.findAll();
		model.addAttribute("specialists", specialists);
		return "admin/doctor";
	}

	@PostMapping("/addDoctor")
	public String addDoctor(@RequestParam("fullname") String fullName, @RequestParam("dob") String dob,
			@RequestParam("qualification") String qualification, @RequestParam("spec") String specialist,
			@RequestParam("email") String email, @RequestParam("mobno") String mobNo,
			@RequestParam("password") String password, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
		}
		try {
			Doctor d = new Doctor(fullName, dob, qualification, specialist, email, mobNo, password);
			doctorRepository.save(d);
			session.setAttribute("succMsg", "Doctor added successfully");
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("errorMsg", "Something went wrong on server");
		}
		return "redirect:/admin/doctor";
	}

	@GetMapping({"/admin/view_doctor", "/admin/view_doctor.jsp"})
	public String adminViewDoctorPage(Model model, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
		}
		List<Doctor> doctors = doctorRepository.findAll();
		model.addAttribute("doctorsList", doctors);
		return "admin/view_doctor";
	}

	@GetMapping({"/admin/edit_doctor", "/admin/edit_doctor.jsp"})
	public String adminEditDoctorPage(@RequestParam("id") int id, Model model, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
		}
		Optional<Doctor> d = doctorRepository.findById(id);
		d.ifPresent(doctor -> model.addAttribute("doctor", doctor));
		List<Specalist> specialists = specialistRepository.findAll();
		model.addAttribute("specialists", specialists);
		return "admin/edit_doctor";
	}

	@PostMapping("/updateDoctor")
	public String updateDoctor(@RequestParam("id") int id, @RequestParam("fullname") String fullName,
			@RequestParam("dob") String dob, @RequestParam("qualification") String qualification,
			@RequestParam("spec") String specialist, @RequestParam("email") String email,
			@RequestParam("mobno") String mobNo, @RequestParam("password") String password, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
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
				d.setPassword(password);
				doctorRepository.save(d);
				session.setAttribute("succMsg", "Doctor updated successfully");
			}
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("errorMsg", "Something went wrong on server");
		}
		return "redirect:/admin/view_doctor";
	}

	@GetMapping("/deleteDoctor")
	public String deleteDoctor(@RequestParam("id") int id, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
		}
		try {
			doctorRepository.deleteById(id);
			session.setAttribute("succMsg", "Doctor deleted successfully");
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("errorMsg", "Something went wrong on server");
		}
		return "redirect:/admin/view_doctor";
	}

	@GetMapping({"/admin/patient", "/admin/patient.jsp"})
	public String adminPatientPage(Model model, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
		}
		List<Appointment> list = appointmentRepository.findAllByOrderByIdDesc();
		model.addAttribute("appointmentList", list);
		model.addAttribute("doctorRepo", doctorRepository);
		return "admin/patient";
	}

	@GetMapping({"/admin/billing", "/admin/billing.jsp"})
	public String adminBillingPage(Model model, HttpSession session) {
		if (session.getAttribute("adminObj") == null) {
			return "redirect:/admin_login";
		}
		List<Bill> bills = billRepository.findAll();
		model.addAttribute("billList", bills);
		model.addAttribute("userRepo", userRepository);
		model.addAttribute("appointmentRepo", appointmentRepository);
		return "admin/billing";
	}
}

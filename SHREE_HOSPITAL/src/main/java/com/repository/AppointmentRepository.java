package com.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.entity.Appointment;

@Repository
public interface AppointmentRepository extends JpaRepository<Appointment, Integer> {
	List<Appointment> findByUserId(int userId);
	List<Appointment> findByDoctorId(int doctorId);
	List<Appointment> findAllByOrderByIdDesc();
	long countByDoctorId(int doctorId);
}

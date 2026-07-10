package com.example.attendance.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.example.attendance.model.Attendance;

public interface AttendanceRepository extends JpaRepository<Attendance, Long> {

    boolean existsByUserIdAndSessionId(String userId, String sessionId);

    boolean existsByDeviceIdAndSessionId(String deviceId, String sessionId);
}
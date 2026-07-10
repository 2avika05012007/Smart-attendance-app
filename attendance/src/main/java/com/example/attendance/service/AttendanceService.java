package com.example.attendance.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.attendance.dto.AttendanceRequest;
import com.example.attendance.model.Attendance;
import com.example.attendance.model.Session;
import com.example.attendance.repository.AttendanceRepository;
import com.example.attendance.repository.SessionRepository;
import com.example.attendance.util.DistanceUtil;

import java.time.LocalDateTime;

@Service
public class AttendanceService {

    @Autowired
    private AttendanceRepository attendanceRepo;

    @Autowired
    private SessionRepository sessionRepo;

    public String markAttendance(AttendanceRequest req) {

        try {
            // 🔹 0. Basic validation
            if (req.qrData == null || req.qrData.isEmpty()) {
                return "QR data missing";
            }

            if (req.sessionId == null) {
                return "Session ID missing";
            }

            // 🔹 1. Check session exists
            Session session = sessionRepo.findById(req.sessionId).orElse(null);
            if (session == null) {
                return "Invalid Session";
            }

            // 🔹 2. Extract QR data (sessionId|timestamp)
            String[] parts = req.qrData.split("\\|");

            if (parts.length != 2) {
                return "Invalid QR Format";
            }

            String sessionIdFromQR = parts[0];
            long qrTime = Long.parseLong(parts[1]);

            // 🔹 3. Validate session match
            if (!sessionIdFromQR.equals(req.sessionId)) {
                return "Session mismatch";
            }

            // 🔹 4. QR expiry check (5 sec)
            long currentTime = System.currentTimeMillis() / 1000;

            if (currentTime - qrTime > 5) {
                return "QR Expired";
            }

            if (qrTime > currentTime) {
                return "Invalid QR Time";
            }

            // 🔹 5. GPS check (100 meters)
            double distance = DistanceUtil.calculate(
                    req.latitude, req.longitude,
                    session.getLatitude(), session.getLongitude()
            );

            if (distance > 100) {
                return "Out of range";
            }

            // 🔹 6. Device restriction
            if (attendanceRepo.existsByDeviceIdAndSessionId(req.deviceId, req.sessionId)) {
                return "This device already used!";
            }

            // 🔹 7. Prevent duplicate user
            if (attendanceRepo.existsByUserIdAndSessionId(req.userId, req.sessionId)) {
                return "User already marked!";
            }

            // 🔹 8. Save attendance
            Attendance att = new Attendance();
            att.setUserId(req.userId);
            att.setSessionId(req.sessionId);
            att.setDeviceId(req.deviceId);
            att.setTime(LocalDateTime.now());

            attendanceRepo.save(att);

            return "Attendance Marked Successfully";

        } catch (Exception e) {
            e.printStackTrace(); // 🔥 VERY IMPORTANT
            return "Error processing attendance";
        }
    }
}
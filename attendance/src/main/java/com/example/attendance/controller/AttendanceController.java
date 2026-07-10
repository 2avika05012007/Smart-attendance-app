package com.example.attendance.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.example.attendance.dto.AttendanceRequest;
import com.example.attendance.model.Session;
import com.example.attendance.repository.SessionRepository;
import com.example.attendance.service.AttendanceService;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*")
public class AttendanceController {

    @Autowired
    private AttendanceService service;

    @Autowired
    private SessionRepository sessionRepo;

    // 🧑‍🏫 Start session
    @PostMapping("/start")
    public String startSession(
            @RequestParam String sessionId,
            @RequestParam double lat,
            @RequestParam double lng) {

        Session s = new Session();
        s.setSessionId(sessionId);
        s.setLatitude(lat);
        s.setLongitude(lng);
        s.setStartTime(System.currentTimeMillis());

        sessionRepo.save(s);

        return "Session Started";
    }

    // 📱 Mark attendance
    @PostMapping("/mark")
    public String mark(@RequestBody AttendanceRequest req) {
        return service.markAttendance(req);
    }

    // 🔄 QR generator (changes every 5 sec)
    @GetMapping("/qr")
    public String getQR(@RequestParam String sessionId) {

        long timestamp = System.currentTimeMillis() / 1000;

        return sessionId + "|" + timestamp;
    }
}
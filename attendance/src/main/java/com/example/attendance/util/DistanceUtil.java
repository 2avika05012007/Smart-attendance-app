package com.example.attendance.util;

public class DistanceUtil {

    public static double calculate(double lat1, double lon1, double lat2, double lon2) {

        final int R = 6371;

        double latDist = Math.toRadians(lat2 - lat1);
        double lonDist = Math.toRadians(lon2 - lon1);

        double a = Math.sin(latDist/2) * Math.sin(latDist/2)
                + Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2))
                * Math.sin(lonDist/2) * Math.sin(lonDist/2);

        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));

        return R * c * 1000; // meters
    }
}
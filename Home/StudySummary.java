
package Home;

import Database.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class StudySummary {

    private int userId;

    public StudySummary(int userId) {
        this.userId = userId;
    }

    public void show() {
        System.out.println("\n========== STUDY SUMMARY ==========");

        final int[] completedSessions = {0};
        final int[] completedTasks = {0};

        // Both database counts run at the same time on separate threads.
        Thread sessionThread = new Thread(new Runnable() {
            public void run() {
                completedSessions[0] = getCount(
                    "SELECT COUNT(*) FROM PomodoroSessions WHERE user_id = ? AND status = 'Completed'");
                System.out.println("Completed Focus Sessions: " + completedSessions[0]);
            }
        });

        Thread taskThread = new Thread(new Runnable() {
            public void run() {
                completedTasks[0] = getCount(
                    "SELECT COUNT(*) FROM Tasks WHERE user_id = ? AND status = 'Completed'");
                System.out.println("Completed Tasks: " + completedTasks[0]);
            }
        });

        System.out.println("Loading study summary...");
        sessionThread.start();
        taskThread.start();

        try {
            sessionThread.join();
            taskThread.join();
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            System.out.println("Summary was interrupted.");
            return;
        }

        // Performance average is shown after both background tasks finish.
        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                System.out.println("Database connection failed!");
                return;
            }

            String sql = "SELECT AVG((score / max_score) * 100) " +
                         "FROM Performance WHERE user_id = ? AND max_score > 0";

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, userId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        double average = rs.getDouble(1);
                        if (rs.wasNull()) {
                            System.out.println("Average Performance: No data");
                        } else {
                            System.out.printf("Average Performance: %.2f%%\n", average);
                        }
                    }
                }
            }
        } catch (Exception e) {
            System.out.println("Error loading performance: " + e.getMessage());
        }

        System.out.println("Study summary completed.");
    }

    private int getCount(String sql) {
        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                System.out.println("Database connection failed in background task.");
                return 0;
            }
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, userId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        return rs.getInt(1);
                    }
                }
            }
        } catch (Exception e) {
            System.out.println("Summary error: " + e.getMessage());
        }
        return 0;
    }
}

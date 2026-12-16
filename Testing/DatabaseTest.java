package Testing;

import Database.DBConnection;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.ResultSet;
import java.sql.SQLException;

public class DatabaseTest {

    private static final String[] REQUIRED_TABLES = {
        "Users",
        "UserSettings",
        "Tasks",
        "Notes",
        "Performance",
        "PomodoroSessions",
        "YouTubeManager",
        "Quizzes",
        "QuizQuestions",
        "QuizAttempts",
        "QuizAttemptAnswers"
    };

    public static void main(String[] args) {
        System.out.println("========== STUDYSPHERE DATABASE TEST ==========");

        int passed = 0;
        int failed = 0;

        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                System.out.println("[FAIL] Database connection");
                System.out.println("Check MySQL service, database name, username and password.");
                return;
            }

            System.out.println("[PASS] Database connection");
            passed++;

            DatabaseMetaData metadata = con.getMetaData();

            for (String table : REQUIRED_TABLES) {
                if (tableExists(metadata, table)) {
                    System.out.println("[PASS] Table exists: " + table);
                    passed++;
                } else {
                    System.out.println("[FAIL] Missing table: " + table);
                    failed++;
                }
            }

        } catch (SQLException e) {
            System.out.println("[FAIL] Database test: " + e.getMessage());
            failed++;
        }

        System.out.println("-----------------------------------------------");
        System.out.println("Passed: " + passed);
        System.out.println("Failed: " + failed);
        System.out.println("===============================================");
    }

    private static boolean tableExists(DatabaseMetaData metadata, String tableName)
            throws SQLException {
        try (ResultSet rs = metadata.getTables(
                null, null, tableName, new String[] {"TABLE"})) {
            return rs.next();
        }
    }
}

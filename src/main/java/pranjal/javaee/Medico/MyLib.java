
package pranjal.javaee.Medico;

import java.sql.*;

public class MyLib {

    private static String env(String key, String fallback) {
        String value = System.getenv(key);
        return (value == null || value.isEmpty()) ? fallback : value;
    }

    public Connection db_connect() {
        Connection cn = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            cn = DriverManager.getConnection(
                env("DB_URL", "jdbc:mysql://localhost:3306/medfinder"),
                env("DB_USER", "root"),
                env("DB_PASSWORD", "")
            );

        } catch (Exception e) {
            System.out.println("Database connection failed: " + e.getMessage());
        }

        return cn;
    }
}

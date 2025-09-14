package net.javaguides.registration.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import net.javaguides.registration.model.Employee;

public class EmployeeDao {

    private String jdbcURL = "jdbc:mysql://localhost:3306/employees?useSSL=false"; // Change DB name
    private String jdbcUsername = "root";   // Change to your MySQL username
    private String jdbcPassword = "Reshmi2005$";   // Change to your MySQL password

    private static final String INSERT_EMPLOYEES_SQL =
            "INSERT INTO employee (first_name, last_name, username, password, address, contact) VALUES (?, ?, ?, ?, ?, ?);";

    // Get Connection
    protected Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver"); // MySQL driver
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // Insert Employee
    public int registerEmployee(Employee employee) throws ClassNotFoundException {
        int result = 0;

        try (Connection connection = getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_EMPLOYEES_SQL)) {

            preparedStatement.setString(1, employee.getFirstName());
            preparedStatement.setString(2, employee.getLastName());
            preparedStatement.setString(3, employee.getUsername());
            preparedStatement.setString(4, employee.getPassword());
            preparedStatement.setString(5, employee.getAddress());
            preparedStatement.setString(6, employee.getContact()); // ✅ Added contact

            System.out.println("Executing query: " + preparedStatement); // Debug query
            result = preparedStatement.executeUpdate();

            if (result > 0) {
                System.out.println("Employee inserted successfully!");
            } else {
                System.out.println("Insert failed!");
            }

        } catch (SQLException e) {
            System.out.println("SQL Exception: " + e.getMessage());
            e.printStackTrace();
        }

        return result;
    }
}


package Controller;

import Database.DatabaseConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UserRegister")
public class UserRegister extends HttpServlet {

    private static final Logger LOGGER =
            Logger.getLogger(UserRegister.class.getName());

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Get registration details
        String username = request.getParameter("Username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("repassword");

        // Validate empty fields
        if (isEmpty(username) || isEmpty(password)
                || isEmpty(confirmPassword)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/userRegister.jsp?error=emptyFields"
            );
            return;
        }

        username = username.trim();

        // Check password length
        if (password.length() < 8) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/userRegister.jsp?error=weakPassword"
            );
            return;
        }

        // Check password and confirm password
        if (!password.equals(confirmPassword)) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/userRegister.jsp?error=passwordMismatch"
            );
            return;
        }

        String checkSql =
                "SELECT username FROM login WHERE username = ?";

        String insertSql =
                "INSERT INTO login (username, password) VALUES (?, ?)";

        try (Connection con =
                     DatabaseConnection.initializeDatabase()) {

            // Check whether username already exists
            try (PreparedStatement checkPst =
                         con.prepareStatement(checkSql)) {

                checkPst.setString(1, username);

                try (ResultSet rs = checkPst.executeQuery()) {
                    if (rs.next()) {
                        response.sendRedirect(
                                request.getContextPath()
                                + "/userRegister.jsp?error=usernameExists"
                        );
                        return;
                    }
                }
            }

            // Insert new user
            try (PreparedStatement pst =
                         con.prepareStatement(insertSql)) {

                pst.setString(1, username);
                pst.setString(2, password);

                int rowsInserted = pst.executeUpdate();

                if (rowsInserted > 0) {
                    response.sendRedirect(
                            request.getContextPath()
                            + "/index.jsp?success=registered"
                    );
                } else {
                    response.sendRedirect(
                            request.getContextPath()
                            + "/userRegister.jsp?error=registrationFailed"
                    );
                }
            }

        } catch (SQLException e) {

            LOGGER.log(Level.SEVERE,
                    "Database error during user registration", e);

            // Handle duplicate username constraint
            if ("23000".equals(e.getSQLState())) {
                response.sendRedirect(
                        request.getContextPath()
                        + "/userRegister.jsp?error=usernameExists"
                );
            } else {
                response.sendRedirect(
                        request.getContextPath()
                        + "/userRegister.jsp?error=databaseError"
                );
            }

        } catch (Exception e) {

            LOGGER.log(Level.SEVERE,
                    "Unexpected error during user registration", e);

            response.sendRedirect(
                    request.getContextPath()
                    + "/userRegister.jsp?error=registrationFailed"
            );
        }
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}

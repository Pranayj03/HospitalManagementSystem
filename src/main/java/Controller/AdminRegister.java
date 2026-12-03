
package Controller;

import Database.DatabaseConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AdminRegister")
public class AdminRegister extends HttpServlet {

    private static final Logger LOGGER =
            Logger.getLogger(AdminRegister.class.getName());

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("pass");
        String confirmPassword = request.getParameter("re_pass");
        String agreeTerms = request.getParameter("agree-term");

        String registerPage =
                request.getContextPath() + "/adminRegister.jsp";

        // Validate empty fields
        if (isEmpty(email) || isEmpty(password)
                || isEmpty(confirmPassword)) {

            response.sendRedirect(registerPage + "?error=empty");
            return;
        }

        email = email.trim().toLowerCase();

        // Validate email
        if (!email.matches(
                "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {

            response.sendRedirect(registerPage + "?error=email");
            return;
        }

        // Validate password length
        if (password.length() < 8) {

            response.sendRedirect(registerPage + "?error=password");
            return;
        }

        // Check password confirmation
        if (!password.equals(confirmPassword)) {

            response.sendRedirect(registerPage + "?error=mismatch");
            return;
        }

        // Check terms and conditions
        if (!"yes".equals(agreeTerms) && !"on".equals(agreeTerms)) {

            response.sendRedirect(registerPage + "?error=terms");
            return;
        }

        // SQL query
        String sql = "INSERT INTO adminreg (email, password) VALUES (?, ?)";

        try (Connection con =
                     DatabaseConnection.initializeDatabase();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, email);
            pst.setString(2, password);

            int result = pst.executeUpdate();

            if (result > 0) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/adminLogin.jsp?success=registered");

            } else {

                response.sendRedirect(
                        registerPage + "?error=failed");
            }

        } catch (SQLException e) {

            LOGGER.log(Level.SEVERE,
                    "Error while registering admin", e);

            if ("23000".equals(e.getSQLState())) {

                response.sendRedirect(
                        registerPage + "?error=duplicate");

            } else {

                response.sendRedirect(
                        registerPage + "?error=database");
            }

        } catch (ClassNotFoundException e) {

            LOGGER.log(Level.SEVERE,
                    "Database driver not found", e);

            response.sendRedirect(
                    registerPage + "?error=database");
        }
    }

    // Check empty values
    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}

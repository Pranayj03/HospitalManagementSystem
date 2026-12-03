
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
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {

    private static final Logger LOGGER =
            Logger.getLogger(AdminLogin.class.getName());

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Get login details
        String username = request.getParameter("your_name");
        String password = request.getParameter("your_pass");

        // Validate input
        if (username == null || username.trim().isEmpty()
                || password == null || password.isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() + "/index.jsp?error=empty");
            return;
        }

        username = username.trim();

        // SQL query
        String sql = "SELECT username FROM adminreg "
                   + "WHERE username = ? AND password = ?";

        try (Connection con =
                     DatabaseConnection.initializeDatabase();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, username);
            pst.setString(2, password);

            try (ResultSet rs = pst.executeQuery()) {

                if (rs.next()) {

                    // Prevent session fixation
                    HttpSession oldSession = request.getSession(false);

                    if (oldSession != null) {
                        oldSession.invalidate();
                    }

                    // Create authenticated admin session
                    HttpSession session = request.getSession(true);

                    session.setAttribute(
                            "adminUsername", rs.getString("username"));

                    session.setAttribute("adminLoggedIn", true);

                    // Session expires after 30 minutes of inactivity
                    session.setMaxInactiveInterval(30 * 60);

                    // Login successful
                    response.sendRedirect(
                            request.getContextPath()
                            + "/AdminHome.jsp");

                } else {

                    // Invalid username or password
                    response.sendRedirect(
                            request.getContextPath()
                            + "/index.jsp?error=invalid");
                }
            }

        } catch (SQLException | ClassNotFoundException e) {

            LOGGER.log(Level.SEVERE,
                    "Error during admin login", e);

            response.sendRedirect(
                    request.getContextPath()
                    + "/index.jsp?error=database");
        }
    }
}

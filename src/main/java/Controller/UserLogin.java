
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

@WebServlet("/UserLogin")
public class UserLogin extends HttpServlet {

    private static final Logger LOGGER =
            Logger.getLogger(UserLogin.class.getName());

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Check empty fields
        if (username == null || username.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/index.jsp?error=emptyFields"
            );
            return;
        }

        // SQL query to verify login credentials
        String sql = "SELECT * FROM login WHERE username = ? AND password = ?";

        try (Connection con = DatabaseConnection.initializeDatabase();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, username.trim());
            pst.setString(2, password);

            try (ResultSet rs = pst.executeQuery()) {

                if (rs.next()) {

                    // Create user session after successful login
                    HttpSession session = request.getSession(true);

                    session.setAttribute("userLoggedIn", true);
                    session.setAttribute("username", username.trim());

                    // Redirect to User Home Page
                    response.sendRedirect(
                            request.getContextPath()
                            + "/UserHome.jsp?success=login"
                    );

                } else {

                    // Invalid username or password
                    response.sendRedirect(
                            request.getContextPath()
                            + "/index.jsp?error=invalidCredentials"
                    );
                }
            }

        } catch (SQLException e) {

            LOGGER.log(Level.SEVERE,
                    "Database error during user login", e);

            response.sendRedirect(
                    request.getContextPath()
                    + "/index.jsp?error=databaseError"
            );

        } catch (Exception e) {

            LOGGER.log(Level.SEVERE,
                    "Unexpected error during user login", e);

            response.sendRedirect(
                    request.getContextPath()
                    + "/index.jsp?error=loginFailed"
            );
        }
    }
}

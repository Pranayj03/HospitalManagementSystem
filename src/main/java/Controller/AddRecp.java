
package Controller;

import Database.DatabaseConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddRecp")
public class AddRecp extends HttpServlet {

    private static final Logger LOGGER =
            Logger.getLogger(AddRecp.class.getName());

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        // Get receptionist details from form
        String fname = request.getParameter("fname");
        String lname = request.getParameter("lname");
        String phone = request.getParameter("Mobile");

        // Validate required fields
        if (isEmpty(fname) || isEmpty(lname) || isEmpty(phone)) {

            response.sendRedirect("AddRecp.jsp?error=empty");
            return;
        }

        // Validate mobile number
        if (!phone.trim().matches("[0-9]{10}")) {

            response.sendRedirect("AddRecp.jsp?error=invalidMobile");
            return;
        }

        // Get current date and time
        String dateAndTime =
                new SimpleDateFormat("dd-MM-yyyy HH:mm:ss")
                        .format(new Date());

        // SQL query
        String sql = "INSERT INTO recp "
                + "(fname, lname, Mobile, DateAndTime) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection con =
                     DatabaseConnection.initializeDatabase();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, fname.trim());
            pst.setString(2, lname.trim());
            pst.setString(3, phone.trim());
            pst.setString(4, dateAndTime);

            int result = pst.executeUpdate();

            if (result > 0) {

                response.sendRedirect(
                        "AdminHome.jsp?success=receptionistAdded");

            } else {

                response.sendRedirect(
                        "AddRecp.jsp?error=failed");
            }

        } catch (SQLException | ClassNotFoundException e) {

            LOGGER.log(Level.SEVERE,
                    "Error while adding receptionist to database", e);

            response.sendRedirect(
                    "AddRecp.jsp?error=database");
        }
    }

    // Check null or empty values
    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}

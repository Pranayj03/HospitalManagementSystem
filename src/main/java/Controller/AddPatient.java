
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

@WebServlet("/AddPatient")
public class AddPatient extends HttpServlet {

    private static final Logger LOGGER =
            Logger.getLogger(AddPatient.class.getName());

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        // Get patient details from form
        String fname = request.getParameter("fname");
        String lname = request.getParameter("lname");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("Mobile");
        String city = request.getParameter("City");
        String email = request.getParameter("email");
        String age = request.getParameter("age");
        String address = request.getParameter("address");

        // Validate required fields
        if (isEmpty(fname) || isEmpty(lname)
                || isEmpty(gender) || isEmpty(phone)
                || isEmpty(email) || isEmpty(age)
                || isEmpty(address)) {

            response.sendRedirect("addpatient.jsp?error=empty");
            return;
        }

        int patientAge;

        try {
            patientAge = Integer.parseInt(age.trim());

            if (patientAge <= 0 || patientAge > 120) {
                response.sendRedirect("addpatient.jsp?error=invalidAge");
                return;
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("addpatient.jsp?error=invalidAge");
            return;
        }

        // Get current date and time
        String dateAndTime =
                new SimpleDateFormat("dd-MM-yyyy HH:mm:ss")
                        .format(new Date());

        // SQL query
        String sql = "INSERT INTO patient "
                + "(fname, lname, gender, City, email, age, "
                + "address, DateAndTime, Mobile) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con =
                     DatabaseConnection.initializeDatabase();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, fname.trim());
            pst.setString(2, lname.trim());
            pst.setString(3, gender);
            pst.setString(4, city);
            pst.setString(5, email.trim());
            pst.setInt(6, patientAge);
            pst.setString(7, address.trim());
            pst.setString(8, dateAndTime);
            pst.setString(9, phone.trim());

            int result = pst.executeUpdate();

            if (result > 0) {

                response.sendRedirect(
                        "UserHome.jsp?success=patientAdded");

            } else {

                response.sendRedirect(
                        "addpatient.jsp?error=failed");
            }

        } catch (SQLException | ClassNotFoundException e) {

            LOGGER.log(Level.SEVERE,
                    "Error while adding patient to database", e);

            response.sendRedirect(
                    "addpatient.jsp?error=database");
        }
    }

    // Check empty or null values
    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}

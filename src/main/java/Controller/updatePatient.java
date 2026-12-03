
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

@WebServlet("/updatePatient")
public class updatePatient extends HttpServlet {

    private static final Logger LOGGER =
            Logger.getLogger(updatePatient.class.getName());

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Get patient details from the form
        String fname = request.getParameter("fname");
        String lname = request.getParameter("lname");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("Mobile");
        String city = request.getParameter("City");
        String email = request.getParameter("email");
        String age = request.getParameter("age");
        String address = request.getParameter("address");

        // Validate required fields
        if (isEmpty(fname) || isEmpty(lname) ||
            isEmpty(gender) || isEmpty(phone) ||
            isEmpty(city) || isEmpty(email) ||
            isEmpty(age) || isEmpty(address)) {

            response.sendRedirect(
                request.getContextPath()
                + "/updatePatient.jsp?error=PleaseFillAllFields"
            );
            return;
        }

        // SQL query to update patient details
        String sql = "UPDATE patient SET "
                   + "fname = ?, lname = ?, gender = ?, "
                   + "City = ?, email = ?, age = ?, address = ? "
                   + "WHERE Mobile = ?";

        try (Connection con =
                    DatabaseConnection.initializeDatabase();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, fname.trim());
            pst.setString(2, lname.trim());
            pst.setString(3, gender);
            pst.setString(4, city.trim());
            pst.setString(5, email.trim());
            pst.setString(6, age.trim());
            pst.setString(7, address.trim());
            pst.setString(8, phone.trim());

            int rowsUpdated = pst.executeUpdate();

            if (rowsUpdated > 0) {
                response.sendRedirect(
                    request.getContextPath()
                    + "/AdminHome.jsp?success=PatientUpdated"
                );
            } else {
                response.sendRedirect(
                    request.getContextPath()
                    + "/updatePatient.jsp?error=PatientNotFound"
                );
            }

        } catch (SQLException e) {

            LOGGER.log(Level.SEVERE,
                    "Error while updating patient details", e);

            response.sendRedirect(
                request.getContextPath()
                + "/updatePatient.jsp?error=DatabaseError"
            );

        } catch (Exception e) {

            LOGGER.log(Level.SEVERE,
                    "Unexpected error while updating patient", e);

            response.sendRedirect(
                request.getContextPath()
                + "/updatePatient.jsp?error=UnexpectedError"
            );
        }
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}

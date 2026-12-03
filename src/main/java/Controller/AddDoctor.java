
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

@WebServlet("/AddDoctor")
public class AddDoctor extends HttpServlet {

    private static final Logger LOGGER =
            Logger.getLogger(AddDoctor.class.getName());

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        // Get form parameters
        String sid = request.getParameter("id");
        String fname = request.getParameter("fname");
        String lname = request.getParameter("lname");
        String gender = request.getParameter("gender");
        String phone = request.getParameter("Mobile");
        String city = request.getParameter("City");
        String email = request.getParameter("email");
        String age = request.getParameter("age");
        String address = request.getParameter("address");
        String qualification = request.getParameter("qualification");

        // Validate required fields
        if (sid == null || sid.trim().isEmpty()
                || fname == null || fname.trim().isEmpty()
                || lname == null || lname.trim().isEmpty()
                || phone == null || phone.trim().isEmpty()
                || email == null || email.trim().isEmpty()) {

            response.sendRedirect("addDoctor.jsp?error=empty");
            return;
        }

        int id;
        int doctorAge;

        try {
            id = Integer.parseInt(sid.trim());
            doctorAge = Integer.parseInt(age.trim());

            if (id <= 0 || doctorAge <= 0) {
                response.sendRedirect("addDoctor.jsp?error=invalid");
                return;
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("addDoctor.jsp?error=invalid");
            return;
        }

        // Get current date and time
        String dateAndTime =
                new SimpleDateFormat("dd-MM-yyyy HH:mm:ss")
                        .format(new Date());

        // SQL query
        String sql = "INSERT INTO doctor "
                + "(id, fname, lname, gender, Mobile, City, email, "
                + "age, address, DateAndTime, qualification) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con =
                     DatabaseConnection.initializeDatabase();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setInt(1, id);
            pst.setString(2, fname.trim());
            pst.setString(3, lname.trim());
            pst.setString(4, gender);
            pst.setString(5, phone.trim());
            pst.setString(6, city);
            pst.setString(7, email.trim());
            pst.setInt(8, doctorAge);
            pst.setString(9, address);
            pst.setString(10, dateAndTime);
            pst.setString(11, qualification);

            int result = pst.executeUpdate();

            if (result > 0) {
                response.sendRedirect(
                        "AdminHome.jsp?success=doctorAdded");
            } else {
                response.sendRedirect(
                        "addDoctor.jsp?error=failed");
            }

        } catch (SQLException | ClassNotFoundException e) {

            LOGGER.log(Level.SEVERE,
                    "Error while adding doctor to database", e);

            response.sendRedirect(
                    "addDoctor.jsp?error=database");
        }
    }
}


<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="Database.DatabaseConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#x27;");
    }
%>

<%
    String mob = request.getParameter("mob");

    String fname = "";
    String lname = "";
    String gender = "";
    String city = "";
    String email = "";
    String age = "";
    String address = "";
    String mobile = "";

    boolean found = false;

    if (mob != null && !mob.trim().isEmpty()) {
        String sql = "SELECT * FROM patient WHERE mobile = ?";

        try (Connection con = DatabaseConnection.initializeDatabase();
             PreparedStatement pstmt = con.prepareStatement(sql)) {

            pstmt.setString(1, mob.trim());

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    fname = rs.getString(1);
                    lname = rs.getString(2);
                    gender = rs.getString(3);
                    city = rs.getString(4);
                    email = rs.getString(5);
                    age = rs.getString(6);
                    address = rs.getString(7);
                    mobile = rs.getString(9);

                    found = true;
                }
            }

        } catch (Exception e) {
            application.log("Error loading patient details", e);
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Patient</title>

    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <link rel="stylesheet" type="text/css" href="css/adddataform.css">
    <link rel="stylesheet" type="text/css" href="css/adddatafrm1.css">

    <style>
        body {
            background-image: url("img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-repeat: no-repeat;
        }
    </style>
</head>

<body>

<% if (found) { %>

    <div class="container-contact100">
        <div class="wrap-contact100">

            <div class="contact100-form-title"
                 style="background-image: url('img/bg-01.jpg');">

                <span class="contact100-form-title-1">
                    Update Patient Details
                </span>
            </div>

            <form class="contact100-form validate-form"
                  action="<%= request.getContextPath() %>/updatePatient"
                  method="post">

                <!-- Original mobile number identifies the patient record -->
                <input type="hidden" name="oldMobile"
                       value="<%= escapeHtml(mobile) %>">

                <div class="wrap-input100 validate-input">
                    <span class="label-input100">First Name:</span>
                    <input class="input100" type="text"
                           name="fname"
                           value="<%= escapeHtml(fname) %>"
                           placeholder="Enter First Name" required>
                    <span class="focus-input100"></span>
                </div>

                <div class="wrap-input100 validate-input">
                    <span class="label-input100">Last Name:</span>
                    <input class="input100" type="text"
                           name="lname"
                           value="<%= escapeHtml(lname) %>"
                           placeholder="Enter Last Name" required>
                    <span class="focus-input100"></span>
                </div>

                <div class="wrap-input100 validate-input">
                    <span class="label-input100">Gender:</span>
                    <input class="input100" type="text"
                           name="gender"
                           value="<%= escapeHtml(gender) %>"
                           placeholder="Enter Gender" required>
                    <span class="focus-input100"></span>
                </div>

                <div class="wrap-input100 validate-input">
                    <span class="label-input100">Phone:</span>
                    <input class="input100" type="text"
                           name="mobile"
                           value="<%= escapeHtml(mobile) %>"
                           placeholder="Enter Phone Number" required>
                    <span class="focus-input100"></span>
                </div>

                <div class="wrap-input100 validate-input">
                    <span class="label-input100">City:</span>
                    <input class="input100" type="text"
                           name="city"
                           value="<%= escapeHtml(city) %>"
                           placeholder="Enter City" required>
                    <span class="focus-input100"></span>
                </div>

                <div class="wrap-input100 validate-input">
                    <span class="label-input100">Email:</span>
                    <input class="input100" type="email"
                           name="email"
                           value="<%= escapeHtml(email) %>"
                           placeholder="Enter Email" required>
                    <span class="focus-input100"></span>
                </div>

                <div class="wrap-input100 validate-input">
                    <span class="label-input100">Age:</span>
                    <input class="input100" type="number"
                           name="age"
                           value="<%= escapeHtml(age) %>"
                           placeholder="Enter Age" required>
                    <span class="focus-input100"></span>
                </div>

                <div class="wrap-input100 validate-input">
                    <span class="label-input100">Address:</span>
                    <input class="input100" type="text"
                           name="address"
                           value="<%= escapeHtml(address) %>"
                           placeholder="Enter Address" required>
                    <span class="focus-input100"></span>
                </div>

                <div class="container-contact100-form-btn">
                    <button class="contact100-form-btn" type="submit">
                        <span>
                            Update Patient
                            <i class="fa fa-long-arrow-right m-l-7"
                               aria-hidden="true"></i>
                        </span>
                    </button>
                </div>

            </form>
        </div>
    </div>

<% } else { %>

    <div class="container mt-5">
        <div class="alert alert-warning">
            Patient record not found. Please check the mobile number.
        </div>
        <a href="<%= request.getContextPath() %>/UserHome.jsp"
           class="btn btn-primary">Back to Patient List</a>
    </div>

<% } %>

<script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

</body>
</html>

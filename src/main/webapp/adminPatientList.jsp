
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="Database.DatabaseConnection" %>
<%@ page import="java.net.URLEncoder" %>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%!
    // Escape database values before displaying them in HTML.
    private String escapeHtml(String value) {
        if (value == null) {
            return "";
        }

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#x27;");
    }
%>

<%
    String search = request.getParameter("search");

    if (search == null) {
        search = "";
    }

    search = search.trim();
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Patient List - Hospital Management System</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/adddataform.css">

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/adddatafrm1.css">

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/table.css">

    <style>
        body {
            background-image: url("<%= request.getContextPath() %>/img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
        }

        .searchbar {
            width: 60%;
            margin: 2% auto 0;
        }

        .search {
            width: 60%;
            height: 40px;
            border-radius: 10px;
            text-align: center;
        }

        .text-center {
            color: grey;
            padding: 10px;
            margin-top: 0;
        }

        .table-wrapper {
            width: 95%;
            margin: 20px auto;
            overflow-x: auto;
        }

        .patient-table {
            width: 100%;
            background-color: white;
        }

        .patient-table th,
        .patient-table td {
            padding: 12px;
            text-align: center;
            white-space: nowrap;
        }

        .error-message {
            color: #b00020;
            background: #fff;
            padding: 12px;
            margin: 20px auto;
            width: 90%;
            text-align: center;
        }
    </style>

</head>

<body>

    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">

        <a href="<%= request.getContextPath() %>/AdminHome.jsp"
           class="navbar-brand">

            <img src="<%= request.getContextPath() %>/img/2855.jpeg"
                 height="30"
                 width="100"
                 alt="Hospital Management System">
        </a>

        <button class="navbar-toggler"
                type="button"
                data-toggle="collapse"
                data-target="#navbarSupportedContent"
                aria-controls="navbarSupportedContent"
                aria-expanded="false"
                aria-label="Toggle navigation">

            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse"
             id="navbarSupportedContent">

            <h3>
                <b>Hospital Management System</b>
            </h3>

            <ul class="navbar-nav ml-auto" style="margin-right: 30px;">

                <li class="nav-item">
                    <a class="nav-link"
                       href="<%= request.getContextPath() %>/AdminHome.jsp">
                        Home
                    </a>
                </li>

                <!-- Patient -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="patientDropdown"
                       role="button"
                       data-toggle="dropdown"
                       aria-haspopup="true"
                       aria-expanded="false">
                        PATIENT
                    </a>

                    <div class="dropdown-menu"
                         aria-labelledby="patientDropdown">

                        <a class="dropdown-item"
                           href="<%= request.getContextPath() %>/addpatient.jsp">
                            Add Patient
                        </a>

                        <a class="dropdown-item"
                           href="<%= request.getContextPath() %>/adminPatientList.jsp">
                            Patient List
                        </a>

                    </div>
                </li>

                <!-- Doctor -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="doctorDropdown"
                       role="button"
                       data-toggle="dropdown">
                        DOCTOR
                    </a>

                    <div class="dropdown-menu"
                         aria-labelledby="doctorDropdown">

                        <a class="dropdown-item"
                           href="<%= request.getContextPath() %>/addDoctor.jsp">
                            Add Doctor
                        </a>

                        <a class="dropdown-item"
                           href="<%= request.getContextPath() %>/adminDoctorList.jsp">
                            View Doctor
                        </a>

                    </div>
                </li>

                <!-- Receptionist -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="receptionistDropdown"
                       role="button"
                       data-toggle="dropdown">
                        RECEPTIONIST
                    </a>

                    <div class="dropdown-menu"
                         aria-labelledby="receptionistDropdown">

                        <a class="dropdown-item"
                           href="<%= request.getContextPath() %>/addRecp.jsp">
                            Add Receptionist
                        </a>

                        <a class="dropdown-item"
                           href="<%= request.getContextPath() %>/adminRecpList.jsp">
                            View Receptionist
                        </a>

                    </div>
                </li>

                <!-- Worker -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="workerDropdown"
                       role="button"
                       data-toggle="dropdown">
                        WORKER
                    </a>

                    <div class="dropdown-menu"
                         aria-labelledby="workerDropdown">

                        <a class="dropdown-item"
                           href="<%= request.getContextPath() %>/addWorker.jsp">
                            Add Worker
                        </a>

                        <a class="dropdown-item"
                           href="<%= request.getContextPath() %>/adminWorkerList.jsp">
                            View Worker
                        </a>

                    </div>
                </li>

            </ul>
        </div>
    </nav>

    <!-- Page Heading -->
    <h2 class="text-center">
        Patient List
    </h2>

    <!-- Search Form -->
    <div class="searchbar">

        <form action="<%= request.getContextPath() %>/adminPatientList.jsp"
              method="get">

            <input class="search"
                   type="text"
                   name="search"
                   placeholder="Search by First Name or Last Name"
                   value="<%= escapeHtml(search) %>">

            <button type="submit" class="btn btn-primary">
                <i class="fa fa-search"></i> Search
            </button>

            <a href="<%= request.getContextPath() %>/adminPatientList.jsp"
               class="btn btn-secondary">
                Reset
            </a>

        </form>

    </div>

    <!-- Patient Table -->
    <div class="table-wrapper">

        <table class="table table-bordered table-striped patient-table">

            <thead class="thead-dark">

                <tr>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Gender</th>
                    <th>City</th>
                    <th>Email</th>
                    <th>Age</th>
                    <th>Address</th>
                    <th>Date</th>
                    <th>Mobile</th>
                    <th>Action</th>
                </tr>

            </thead>

            <tbody>

                <%
                    boolean databaseError = false;
                    boolean recordsFound = false;

                    String sql;

                    if (search.isEmpty()) {
                        sql = "SELECT * FROM patient";
                    } else {
                        sql = "SELECT * FROM patient WHERE fname LIKE ? OR lname LIKE ?";
                    }

                    try (
                        Connection con = DatabaseConnection.initializeDatabase();
                        PreparedStatement ps = con.prepareStatement(sql)
                    ) {

                        if (!search.isEmpty()) {
                            String searchValue = "%" + search + "%";

                            ps.setString(1, searchValue);
                            ps.setString(2, searchValue);
                        }

                        try (ResultSet rs = ps.executeQuery()) {

                            while (rs.next()) {

                                recordsFound = true;

                                String mobile = rs.getString(9);

                                String encodedMobile = URLEncoder.encode(
                                    mobile == null ? "" : mobile,
                                    "UTF-8"
                                );
                %>

                <tr>

                    <td><%= escapeHtml(rs.getString(1)) %></td>

                    <td><%= escapeHtml(rs.getString(2)) %></td>

                    <td><%= escapeHtml(rs.getString(3)) %></td>

                    <td><%= escapeHtml(rs.getString(4)) %></td>

                    <td><%= escapeHtml(rs.getString(5)) %></td>

                    <td><%= escapeHtml(rs.getString(6)) %></td>

                    <td><%= escapeHtml(rs.getString(7)) %></td>

                    <td><%= escapeHtml(rs.getString(8)) %></td>

                    <td><%= escapeHtml(mobile) %></td>

                    <td>
                        <a class="btn btn-sm btn-primary"
                           href="<%= request.getContextPath() %>/updatePatient.jsp?mob=<%= encodedMobile %>">
                            Edit
                        </a>

                        <a class="btn btn-sm btn-danger"
                           href="<%= request.getContextPath() %>/deletePatient.jsp?mob=<%= encodedMobile %>"
                           onclick="return confirm('Are you sure you want to delete this patient?');">
                            Delete
                        </a>
                    </td>

                </tr>

                <%
                            }
                        }

                    } catch (Exception e) {

                        databaseError = true;

                        application.log("Error loading patient list", e);
                    }

                    if (databaseError) {
                %>

                    <tr>
                        <td colspan="10" class="text-center text-danger">
                            Unable to load patient records. Please check the database connection.
                        </td>
                    </tr>

                <%
                    } else if (!recordsFound) {
                %>

                    <tr>
                        <td colspan="10" class="text-center">
                            No patient records found.
                        </td>
                    </tr>

                <%
                    }
                %>

            </tbody>

        </table>

    </div>

    <!-- JavaScript -->
    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

</body>
</html>

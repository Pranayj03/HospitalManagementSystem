
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="Database.DatabaseConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%!
    // Prevent HTML injection when displaying database values.
    private String escapeHTML(String value) {
        if (value == null) return "";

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

    <title>Doctor List</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet"
          href="<%=request.getContextPath()%>/css/adddataform.css">

    <link rel="stylesheet"
          href="<%=request.getContextPath()%>/css/adddatafrm1.css">

    <link rel="stylesheet"
          href="<%=request.getContextPath()%>/css/table.css">

    <style>
        body {
            background-image: url("<%=request.getContextPath()%>/img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
        }

        .serchbar {
            width: 60%;
            margin: 25px auto;
            text-align: center;
        }

        .search {
            width: 70%;
            height: 40px;
            border-radius: 10px;
            text-align: center;
            border: 1px solid #ccc;
        }

        .search-btn {
            height: 40px;
            border-radius: 8px;
        }

        .table-responsive {
            overflow-x: auto;
        }

        .error-message {
            color: #b00020;
            text-align: center;
            margin: 20px;
            font-weight: bold;
        }
    </style>
</head>

<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-light bg-light">

    <a href="<%=request.getContextPath()%>/AdminHome.jsp"
       class="navbar-brand">

        <img src="<%=request.getContextPath()%>/img/2855.jpeg"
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

    <div class="collapse navbar-collapse" id="navbarSupportedContent">

        <h3><b>Hospital Management System</b></h3>

        <ul class="navbar-nav ml-auto" style="margin-right:70px;">

            <!-- Home -->
            <li class="nav-item">
                <a class="nav-link"
                   href="<%=request.getContextPath()%>/AdminHome.jsp">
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
                       href="<%=request.getContextPath()%>/addpatient.jsp">
                        Add Patient
                    </a>

                    <a class="dropdown-item"
                       href="<%=request.getContextPath()%>/adminPatientList.jsp">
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
                   data-toggle="dropdown"
                   aria-haspopup="true"
                   aria-expanded="false">
                    DOCTOR
                </a>

                <div class="dropdown-menu"
                     aria-labelledby="doctorDropdown">

                    <a class="dropdown-item"
                       href="<%=request.getContextPath()%>/addDoctor.jsp">
                        Add Doctor
                    </a>

                    <a class="dropdown-item"
                       href="<%=request.getContextPath()%>/adminDoctorList.jsp">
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
                   data-toggle="dropdown"
                   aria-haspopup="true"
                   aria-expanded="false">
                    RECEPTIONIST
                </a>

                <div class="dropdown-menu"
                     aria-labelledby="receptionistDropdown">

                    <a class="dropdown-item"
                       href="<%=request.getContextPath()%>/addRecp.jsp">
                        Add Receptionist
                    </a>

                    <a class="dropdown-item"
                       href="<%=request.getContextPath()%>/adminRecpList.jsp">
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
                   data-toggle="dropdown"
                   aria-haspopup="true"
                   aria-expanded="false">
                    WORKER
                </a>

                <div class="dropdown-menu"
                     aria-labelledby="workerDropdown">

                    <a class="dropdown-item"
                       href="<%=request.getContextPath()%>/addWorker.jsp">
                        Add Worker
                    </a>

                    <a class="dropdown-item"
                       href="<%=request.getContextPath()%>/adminWorkerList.jsp">
                        View Worker
                    </a>
                </div>
            </li>

        </ul>
    </div>
</nav>

<!-- Search Form -->
<div class="serchbar">

    <form action="<%=request.getContextPath()%>/adminDoctorList.jsp"
          method="GET">

        <input class="search"
               type="text"
               name="search"
               placeholder="Search by First Name or Last Name"
               value="<%=escapeHTML(search)%>">

        <button type="submit" class="btn btn-primary search-btn">
            <i class="fa fa-search"></i> Search
        </button>

        <a href="<%=request.getContextPath()%>/adminDoctorList.jsp"
           class="btn btn-secondary search-btn">
            Reset
        </a>

    </form>
</div>

<!-- Doctor Table -->
<div class="container-table100">

    <div class="wrap-table100">

        <div class="table-responsive">

            <table class="table table-bordered table-striped">

                <thead class="thead-dark">
                    <tr>
                        <th>Id</th>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Gender</th>
                        <th>Mobile</th>
                        <th>City</th>
                        <th>Email</th>
                        <th>Age</th>
                        <th>Address</th>
                        <th>Date</th>
                        <th>Qualification</th>
                    </tr>
                </thead>

                <tbody>

                <%
                    boolean recordsFound = false;

                    String sql;

                    if (search.isEmpty()) {
                        sql = "SELECT * FROM doctor";
                    } else {
                        sql = "SELECT * FROM doctor "
                            + "WHERE fname LIKE ? OR lname LIKE ?";
                    }

                    try (
                        Connection con =
                            DatabaseConnection.initializeDatabase();

                        PreparedStatement ps =
                            con.prepareStatement(sql)
                    ) {

                        if (!search.isEmpty()) {
                            ps.setString(1, "%" + search + "%");
                            ps.setString(2, "%" + search + "%");
                        }

                        try (ResultSet rs = ps.executeQuery()) {

                            while (rs.next()) {
                                recordsFound = true;
                %>

                    <tr>
                        <td><%=escapeHTML(rs.getString(1))%></td>
                        <td><%=escapeHTML(rs.getString(2))%></td>
                        <td><%=escapeHTML(rs.getString(3))%></td>
                        <td><%=escapeHTML(rs.getString(4))%></td>
                        <td><%=escapeHTML(rs.getString(5))%></td>
                        <td><%=escapeHTML(rs.getString(6))%></td>
                        <td><%=escapeHTML(rs.getString(7))%></td>
                        <td><%=escapeHTML(rs.getString(8))%></td>
                        <td><%=escapeHTML(rs.getString(9))%></td>
                        <td><%=escapeHTML(rs.getString(10))%></td>
                        <td><%=escapeHTML(rs.getString(11))%></td>
                    </tr>

                <%
                            }
                        }

                    } catch (Exception e) {
                        application.log("Error loading doctor records", e);
                %>

                    <tr>
                        <td colspan="11" class="text-center text-danger">
                            Unable to load doctor records. Check the database
                            connection and SQL configuration.
                        </td>
                    </tr>

                <%
                    }

                    if (recordsFound == false) {
                %>

                    <tr>
                        <td colspan="11" class="text-center">
                            No doctor records found.
                        </td>
                    </tr>

                <%
                    }
                %>

                </tbody>
            </table>

        </div>
    </div>
</div>

<!-- JavaScript Libraries -->
<script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>

<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

<script src="<%=request.getContextPath()%>/js/main.js"></script>

</body>
</html>

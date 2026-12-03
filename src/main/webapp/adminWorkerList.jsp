
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="Database.DatabaseConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <title>Patient List - Hospital Management System</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/adddataform.css">
    <link rel="stylesheet" href="css/adddatafrm1.css">
    <link rel="stylesheet" href="css/table.css">

    <style>

        body {
            background-image: url("img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-attachment: fixed;
        }

        .serchbar {
            width: 60%;
            margin: 25px auto 10px auto;
            text-align: center;
        }

        .search {
            width: 70%;
            height: 40px;
            border-radius: 10px;
            text-align: center;
            border: 1px solid #ccc;
        }

        .text-center {
            color: grey;
            padding: 10px;
        }

        .table-container {
            width: 95%;
            margin: 20px auto;
            overflow-x: auto;
        }

        table {
            width: 100%;
            background-color: white;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #343a40;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .action-link {
            margin: 0 5px;
        }

        .navbar h3 {
            margin-bottom: 0;
        }

    </style>

</head>

<body>

    <!-- Navigation Bar -->

    <nav class="navbar navbar-expand-lg navbar-light bg-light">

        <a href="AdminHome.jsp" class="navbar-brand">
            <img src="img/2855.jpeg"
                 height="30"
                 width="100"
                 alt="Hospital Management System">
        </a>

        <button class="navbar-toggler"
                type="button"
                data-toggle="collapse"
                data-target="#navbarSupportedContent">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse" id="navbarSupportedContent">

            <h3>
                <b>Hospital Management System</b>
            </h3>

            <ul class="navbar-nav ml-auto"
                style="margin-right: 70px;">

                <li class="nav-item">
                    <a class="nav-link" href="AdminHome.jsp">Home</a>
                </li>

                <!-- Patient -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="patientDropdown"
                       data-toggle="dropdown">
                        PATIENT
                    </a>

                    <div class="dropdown-menu">
                        <a class="dropdown-item" href="addpatient.jsp">
                            Add Patient
                        </a>

                        <a class="dropdown-item" href="adminPatientList.jsp">
                            Patient List
                        </a>
                    </div>

                </li>

                <!-- Doctor -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="doctorDropdown"
                       data-toggle="dropdown">
                        DOCTOR
                    </a>

                    <div class="dropdown-menu">
                        <a class="dropdown-item" href="addDoctor.jsp">
                            Add Doctor
                        </a>

                        <a class="dropdown-item" href="adminDoctorList.jsp">
                            View Doctor
                        </a>
                    </div>

                </li>

                <!-- Receptionist -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="receptionistDropdown"
                       data-toggle="dropdown">
                        RECEPTIONIST
                    </a>

                    <div class="dropdown-menu">
                        <a class="dropdown-item" href="addRecp.jsp">
                            Add Receptionist
                        </a>

                        <a class="dropdown-item" href="adminRecpList.jsp">
                            View Receptionist
                        </a>
                    </div>

                </li>

                <!-- Worker -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="workerDropdown"
                       data-toggle="dropdown">
                        WORKER
                    </a>

                    <div class="dropdown-menu">
                        <a class="dropdown-item" href="addWorker.jsp">
                            Add Worker
                        </a>

                        <a class="dropdown-item" href="adminWorkerList.jsp">
                            View Worker
                        </a>
                    </div>

                </li>

            </ul>

        </div>

    </nav>


    <!-- Search Bar -->

    <div class="serchbar">

        <form action="<%=request.getContextPath()%>/adminWorkerList.jsp"
              method="get">

            <input type="text"
                   class="search"
                   name="search"
                   placeholder="Search Worker Here..."
                   value="<%= request.getParameter("search") != null
                       ? request.getParameter("search") : "" %>">

            <button type="submit" class="btn btn-primary">
                <i class="fa fa-search"></i> Search
            </button>

            <a href="adminWorkerList.jsp" class="btn btn-secondary">
                Reset
            </a>

        </form>

    </div>


    <!-- Worker Table -->

    <div class="table-container">

        <table class="table table-bordered table-hover">

            <thead>

                <tr>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Mobile</th>
                    <th>Date</th>
                    <th>Action</th>
                </tr>

            </thead>

            <tbody>

                <%

                    String search = request.getParameter("search");

                    String sql;

                    if (search != null && !search.trim().isEmpty()) {

                        sql = "SELECT * FROM worker "
                            + "WHERE fname LIKE ? OR lname LIKE ?";

                    } else {

                        sql = "SELECT * FROM worker";

                    }

                    try (
                        Connection con = DatabaseConnection.initializeDatabase();
                        PreparedStatement ps = con.prepareStatement(sql)
                    ) {

                        if (search != null && !search.trim().isEmpty()) {

                            String searchValue = "%" + search.trim() + "%";

                            ps.setString(1, searchValue);
                            ps.setString(2, searchValue);

                        }

                        try (ResultSet rs = ps.executeQuery()) {

                            boolean found = false;

                            while (rs.next()) {

                                found = true;

                %>

                <tr>

                    <td>
                        <%= rs.getString("fname") %>
                    </td>

                    <td>
                        <%= rs.getString("lname") %>
                    </td>

                    <td>
                        <%= rs.getString(3) %>
                    </td>

                    <td>
                        <%= rs.getString(4) %>
                    </td>

                    <td>

                        <a href="<%=request.getContextPath()%>/EditWorker?id=<%=rs.getString(1)%>"
                           class="btn btn-sm btn-primary action-link">

                            <i class="fa fa-edit"></i> Edit

                        </a>

                        <a href="<%=request.getContextPath()%>/deleteWorker?id=<%=rs.getString(1)%>"
                           class="btn btn-sm btn-danger action-link"
                           onclick="return confirm('Are you sure you want to delete this worker?');">

                            <i class="fa fa-trash"></i> Delete

                        </a>

                    </td>

                </tr>

                <%

                            }

                            if (!found) {

                %>

                <tr>

                    <td colspan="5" class="text-center">
                        No workers found.
                    </td>

                </tr>

                <%

                            }

                        }

                    } catch (Exception e) {

                        application.log("Error loading worker list", e);

                %>

                <tr>

                    <td colspan="5" class="text-danger text-center">
                        Unable to load worker records.
                        Please check the database connection.
                    </td>

                </tr>

                <%

                    }

                %>

            </tbody>

        </table>

    </div>


    <!-- JavaScript -->

    <script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

</body>
</html>

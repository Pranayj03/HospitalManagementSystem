
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="Database.DatabaseConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%!
    // Returns the number of records in a database table.
    private int getTableCount(Connection con, String tableName)
            throws Exception {

        String sql = "SELECT COUNT(*) FROM " + tableName;

        try (
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }

        return 0;
    }
%>

<%
    int patientCount = 0;
    int doctorCount = 0;
    int recpCount = 0;
    int workerCount = 0;

    String dbError = null;

    try (Connection con = DatabaseConnection.initializeDatabase()) {

        patientCount = getTableCount(con, "patient");
        doctorCount = getTableCount(con, "doctor");
        recpCount = getTableCount(con, "recp");
        workerCount = getTableCount(con, "worker");

    } catch (Exception e) {
        application.log("Error loading Admin Dashboard", e);
        dbError = "Unable to load dashboard statistics. Please check your database connection and table names.";
    }
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Home - Hospital Management System</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

    <style>

        body {
            background-image: url("<%=request.getContextPath()%>/img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
        }

        .dashboard-container {
            padding: 25px 15px;
        }

        .dashboard-card {
            margin-top: 20px;
            min-height: 180px;
            border: none;
            border-radius: 8px;
            overflow: hidden;
            color: white;
            box-shadow: 0 3px 10px rgba(0,0,0,0.15);
        }

        .dashboard-card .card-body {
            position: relative;
            padding: 25px;
        }

        .dashboard-card h6 {
            text-align: center;
            font-weight: bold;
        }

        .dashboard-card h6 a {
            color: white;
            text-decoration: none;
        }

        .dashboard-card h1 {
            text-align: center;
            font-size: 55px;
            font-weight: bold;
        }

        .dashboard-icon {
            position: absolute;
            right: 15px;
            bottom: 5px;
            font-size: 65px;
            opacity: 0.20;
            transform: rotate(-25deg);
        }

        .patient-card {
            background-color: #28a745;
        }

        .doctor-card {
            background-color: #dc3545;
        }

        .receptionist-card {
            background-color: #17a2b8;
        }

        .worker-card {
            background-color: #ffc107;
            color: #212529;
        }

        .worker-card h6 a {
            color: #212529;
        }

        .error-message {
            margin: 20px;
            padding: 15px;
            background-color: #f8d7da;
            color: #721c24;
            border-radius: 5px;
            text-align: center;
        }

        @media screen and (max-width: 768px) {
            .navbar h3 {
                font-size: 18px;
            }

            .dashboard-card h1 {
                font-size: 40px;
            }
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
            <li class="nav-item active">
                <a class="nav-link"
                   href="<%=request.getContextPath()%>/AdminHome.jsp">
                    Home
                    <span class="sr-only">(current)</span>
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

<!-- Dashboard -->
<div class="container-fluid dashboard-container">

    <% if (dbError != null) { %>

        <div class="error-message">
            <%=dbError%>
        </div>

    <% } else { %>

        <div class="row">

            <!-- Patient Card -->
            <div class="col-xl-3 col-lg-6 col-md-6">

                <div class="card dashboard-card patient-card">

                    <div class="card-body">

                        <div class="dashboard-icon">
                            <i class="fa fa-user"></i>
                        </div>

                        <h6 class="text-uppercase">
                            <a href="<%=request.getContextPath()%>/adminPatientList.jsp">
                                Patient
                            </a>
                        </h6>

                        <h1><%=patientCount%></h1>

                    </div>
                </div>
            </div>

            <!-- Doctor Card -->
            <div class="col-xl-3 col-lg-6 col-md-6">

                <div class="card dashboard-card doctor-card">

                    <div class="card-body">

                        <div class="dashboard-icon">
                            <i class="fa fa-user-md"></i>
                        </div>

                        <h6 class="text-uppercase">
                            <a href="<%=request.getContextPath()%>/adminDoctorList.jsp">
                                Doctor
                            </a>
                        </h6>

                        <h1><%=doctorCount%></h1>

                    </div>
                </div>
            </div>

            <!-- Receptionist Card -->
            <div class="col-xl-3 col-lg-6 col-md-6">

                <div class="card dashboard-card receptionist-card">

                    <div class="card-body">

                        <div class="dashboard-icon">
                            <i class="fa fa-users"></i>
                        </div>

                        <h6 class="text-uppercase">
                            <a href="<%=request.getContextPath()%>/adminRecpList.jsp">
                                Receptionist
                            </a>
                        </h6>

                        <h1><%=recpCount%></h1>

                    </div>
                </div>
            </div>

            <!-- Worker Card -->
            <div class="col-xl-3 col-lg-6 col-md-6">

                <div class="card dashboard-card worker-card">

                    <div class="card-body">

                        <div class="dashboard-icon">
                            <i class="fa fa-users"></i>
                        </div>

                        <h6 class="text-uppercase">
                            <a href="<%=request.getContextPath()%>/adminWorkerList.jsp">
                                Worker
                            </a>
                        </h6>

                        <h1><%=workerCount%></h1>

                    </div>
                </div>
            </div>

        </div>

    <% } %>

</div>

<!-- JavaScript Libraries -->
<script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>

<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

</body>
</html>

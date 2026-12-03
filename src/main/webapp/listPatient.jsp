
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="Database.DatabaseConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>User Home - Hospital Management System</title>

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
            width: 65%;
            height: 40px;
            border-radius: 10px;
            text-align: center;
            border: 1px solid #ccc;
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
            vertical-align: middle;
        }

        th {
            background-color: #343a40;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .navbar-brand img {
            object-fit: contain;
        }

        .navbar-nav {
            margin-left: auto;
        }

        .navbar h3 {
            margin-bottom: 0;
        }

    </style>

</head>

<body>

    <!-- Navigation Bar -->

    <nav class="navbar navbar-expand-lg navbar-light bg-light">

        <a href="UserHome.jsp" class="navbar-brand">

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

        <div class="collapse navbar-collapse"
             id="navbarSupportedContent">

            <ul class="navbar-nav">

                <!-- Home -->

                <li class="nav-item active">

                    <a class="nav-link" href="UserHome.jsp">
                        Home
                    </a>

                </li>

                <!-- Patient Dropdown -->

                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="patientDropdown"
                       role="button"
                       data-toggle="dropdown">

                        PATIENT

                    </a>

                    <div class="dropdown-menu"
                         aria-labelledby="patientDropdown">

                        <a class="dropdown-item" href="addpatient.jsp">
                            Add Patient
                        </a>

                        <a class="dropdown-item" href="listPatient.jsp">
                            Patient List
                        </a>

                    </div>

                </li>

                <!-- Billing Dropdown -->

                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="billingDropdown"
                       role="button"
                       data-toggle="dropdown">

                        BILLING

                    </a>

                    <div class="dropdown-menu"
                         aria-labelledby="billingDropdown">

                        <a class="dropdown-item" href="#">
                            Add Bill
                        </a>

                        <a class="dropdown-item" href="#">
                            View Bill
                        </a>

                    </div>

                </li>

            </ul>

        </div>

    </nav>


    <!-- Search Bar -->

    <div class="serchbar">

        <form action="<%=request.getContextPath()%>/UserHome.jsp"
              method="get">

            <input type="text"
                   class="search"
                   name="search"
                   placeholder="Search Patient Here..."
                   value="<%= request.getParameter("search") != null
                       ? request.getParameter("search") : "" %>">

            <button type="submit" class="btn btn-primary">

                <i class="fa fa-search"></i> Search

            </button>

            <a href="UserHome.jsp" class="btn btn-secondary">
                Reset
            </a>

        </form>

    </div>


    <!-- Patient Records Table -->

    <div class="table-container">

        <table class="table table-bordered table-hover">

            <thead>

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

                </tr>

            </thead>

            <tbody>

                <%

                    String search = request.getParameter("search");

                    String sql;

                    if (search != null && !search.trim().isEmpty()) {

                        sql = "SELECT * FROM patient "
                            + "WHERE fname LIKE ? OR lname LIKE ?";

                    } else {

                        sql = "SELECT * FROM patient";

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

                    <td><%= rs.getString(1) %></td>

                    <td><%= rs.getString(2) %></td>

                    <td><%= rs.getString(3) %></td>

                    <td><%= rs.getString(4) %></td>

                    <td><%= rs.getString(5) %></td>

                    <td><%= rs.getString(6) %></td>

                    <td><%= rs.getString(7) %></td>

                    <td><%= rs.getString(8) %></td>

                    <td><%= rs.getString(9) %></td>

                </tr>

                <%

                            }

                            if (!found) {

                %>

                <tr>

                    <td colspan="9"
                        class="text-center text-danger">

                        No patient records found.

                    </td>

                </tr>

                <%

                            }

                        }

                    } catch (Exception e) {

                        application.log("Error loading patient records", e);

                %>

                <tr>

                    <td colspan="9"
                        class="text-center text-danger">

                        Unable to load patient records.
                        Please check your database connection.

                    </td>

                </tr>

                <%

                    }

                %>

            </tbody>

        </table>

    </div>


    <!-- JavaScript Libraries -->

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

</body>

</html>


<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>User Home</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <style>
        body {
            background-image: url("<%=request.getContextPath()%>/img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
        }

        .navbar-brand img {
            object-fit: contain;
        }

        .dropdown-menu {
            min-width: 180px;
        }
    </style>
</head>

<body>

    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">

        <a href="<%=request.getContextPath()%>/UserHome.jsp"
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

        <div class="collapse navbar-collapse"
             id="navbarSupportedContent">

            <ul class="navbar-nav mr-auto">

                <!-- Home -->
                <li class="nav-item active">
                    <a class="nav-link"
                       href="<%=request.getContextPath()%>/UserHome.jsp">
                        Home
                        <span class="sr-only">(current)</span>
                    </a>
                </li>

                <!-- Patient Menu -->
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
                           href="<%=request.getContextPath()%>/listPatient.jsp">
                            Patient List
                        </a>

                    </div>
                </li>

                <!-- Billing Menu -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="billingDropdown"
                       role="button"
                       data-toggle="dropdown"
                       aria-haspopup="true"
                       aria-expanded="false">

                        Billing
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

    <!-- Page Content -->
    <div class="container mt-4">
        <h3 class="text-center">
            Welcome to Hospital Management System
        </h3>
    </div>

    <!-- JavaScript: jQuery, Popper.js, Bootstrap -->
    <script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

</body>
</html>

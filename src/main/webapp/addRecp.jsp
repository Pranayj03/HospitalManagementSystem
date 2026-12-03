
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Receptionist Registration</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/adddataform.css">
    <link rel="stylesheet" href="css/adddatafrm1.css">

    <style>
        body {
            background-image: url("img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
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
            data-target="#navbarSupportedContent"
            aria-controls="navbarSupportedContent"
            aria-expanded="false"
            aria-label="Toggle navigation">

        <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarSupportedContent">

        <h3>
            <b>Hospital Management System</b>
        </h3>

        <ul class="navbar-nav ml-auto" style="margin-right:70px;">

            <!-- Home -->
            <li class="nav-item active">
                <a class="nav-link" href="AdminHome.jsp">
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
                   role="button"
                   data-toggle="dropdown"
                   aria-haspopup="true"
                   aria-expanded="false">

                    DOCTOR
                </a>

                <div class="dropdown-menu"
                     aria-labelledby="doctorDropdown">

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
                   role="button"
                   data-toggle="dropdown"
                   aria-haspopup="true"
                   aria-expanded="false">

                    RECEPTIONIST
                </a>

                <div class="dropdown-menu"
                     aria-labelledby="receptionistDropdown">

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
                   role="button"
                   data-toggle="dropdown"
                   aria-haspopup="true"
                   aria-expanded="false">

                    WORKER
                </a>

                <div class="dropdown-menu"
                     aria-labelledby="workerDropdown">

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


<!-- Receptionist Registration Form -->

<div class="container-contact100">

    <div class="wrap-contact100">

        <div class="contact100-form-title"
             style="background-image:url('img/bg-01.jpg');">

            <span class="contact100-form-title-1">
                Receptionist Registration Form
            </span>

        </div>


        <!-- Connect JSP to AddRecp Servlet -->

        <form class="contact100-form validate-form"
              action="<%= request.getContextPath() %>/AddRecp"
              method="post">

            <!-- First Name -->
            <div class="wrap-input100 validate-input"
                 data-validate="First Name is required">

                <span class="label-input100">First Name:</span>

                <input class="input100"
                       type="text"
                       name="fname"
                       placeholder="Enter First Name"
                       required>

                <span class="focus-input100"></span>
            </div>


            <!-- Last Name -->
            <div class="wrap-input100 validate-input"
                 data-validate="Last Name is required">

                <span class="label-input100">Last Name:</span>

                <input class="input100"
                       type="text"
                       name="lname"
                       placeholder="Enter Last Name"
                       required>

                <span class="focus-input100"></span>
            </div>


            <!-- Phone -->
            <div class="wrap-input100 validate-input"
                 data-validate="Phone Number is required">

                <span class="label-input100">Phone:</span>

                <input class="input100"
                       type="tel"
                       name="Mobile"
                       placeholder="Enter Phone Number"
                       pattern="[0-9]{10}"
                       maxlength="10"
                       required>

                <span class="focus-input100"></span>
            </div>


            <!-- Submit Button -->
            <div class="container-contact100-form-btn">

                <button class="contact100-form-btn"
                        type="submit">

                    <span>
                        Submit

                        <i class="fa fa-long-arrow-right m-l-7"
                           aria-hidden="true"></i>
                    </span>

                </button>

            </div>

        </form>

    </div>
</div>


<!-- JavaScript Libraries -->

<script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>

<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

<!-- Custom JavaScript -->
<script src="js/main.js"></script>

</body>
</html>


<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Patient Registration</title>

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

    <a href="index.jsp" class="navbar-brand">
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

        <ul class="navbar-nav mr-auto">

            <li class="nav-item active">
                <a class="nav-link" href="index.jsp">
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

                    <a class="dropdown-item" href="addpatient.jsp">
                        Add Patient
                    </a>

                    <a class="dropdown-item" href="listPatient.jsp">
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


<!-- Patient Registration Form -->

<div class="container-contact100">

    <div class="wrap-contact100">

        <div class="contact100-form-title"
             style="background-image:url('img/bg-01.jpg');">

            <span class="contact100-form-title-1">
                Patient Registration Form
            </span>

        </div>


        <!-- Connect JSP to AddPatient Servlet -->

        <form class="contact100-form validate-form"
              action="<%= request.getContextPath() %>/AddPatient"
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


            <!-- Gender -->
            <div class="wrap-input100 validate-input"
                 data-validate="Gender is required">

                <span class="label-input100">Gender:</span>

                <select class="input100"
                        name="gender"
                        required>

                    <option value="">Select Gender</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>

                </select>

                <span class="focus-input100"></span>
            </div>


            <!-- Phone -->
            <div class="wrap-input100 validate-input"
                 data-validate="Phone is required">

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


            <!-- City -->
            <div class="wrap-input100 validate-input"
                 data-validate="City is required">

                <span class="label-input100">City:</span>

                <input class="input100"
                       type="text"
                       name="City"
                       placeholder="Enter City"
                       required>

                <span class="focus-input100"></span>
            </div>


            <!-- Email -->
            <div class="wrap-input100 validate-input"
                 data-validate="Valid Email is required">

                <span class="label-input100">Email:</span>

                <input class="input100"
                       type="email"
                       name="email"
                       placeholder="Enter Email"
                       required>

                <span class="focus-input100"></span>
            </div>


            <!-- Age -->
            <div class="wrap-input100 validate-input"
                 data-validate="Age is required">

                <span class="label-input100">Age:</span>

                <input class="input100"
                       type="number"
                       name="age"
                       placeholder="Enter Age"
                       min="1"
                       max="120"
                       required>

                <span class="focus-input100"></span>
            </div>


            <!-- Address -->
            <div class="wrap-input100 validate-input"
                 data-validate="Address is required">

                <span class="label-input100">Address:</span>

                <input class="input100"
                       type="text"
                       name="address"
                       placeholder="Enter Address"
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

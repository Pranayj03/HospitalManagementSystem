
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hospital Management System - Admin Registration</title>

    <!-- Material Design Icons -->
    <link rel="stylesheet"
          href="fonts/material-icon/css/material-design-iconic-font.min.css">

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <!-- Registration CSS -->
    <link rel="stylesheet" href="css/register.css" type="text/css">

    <style>
        body {
            background-image: url("img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
        }

        h1 {
            color: white;
            text-align: center;
            margin-top: 20px;
        }

        .navbar-brand img {
            object-fit: contain;
        }

        .signup {
            padding: 30px 0;
        }
    </style>
</head>

<body>

    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-md navbar-light bg-light">

        <a href="index.jsp" class="navbar-brand">
            <img src="img/2855.jpeg"
                 height="30"
                 width="100"
                 alt="Hospital Management System">
        </a>

        <button type="button"
                class="navbar-toggler"
                data-toggle="collapse"
                data-target="#navbarCollapse">

            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarCollapse">

            <div class="navbar-nav ml-auto"
                 style="margin-right: 30px;">

                <a class="nav-link" href="index.jsp">Home</a>

                <a class="nav-link" href="adminLogin.jsp">Admin</a>

            </div>
        </div>
    </nav>

    <!-- Page Heading -->
    <div>
        <h1>
            <b>Hospital Management System</b>
        </h1>
    </div>

    <!-- Registration Form -->
    <section class="signup">

        <div class="container">

            <div class="signup-content">

                <div class="signup-form">

                    <h2 class="form-title">Sign Up</h2>

                    <form action="<%= request.getContextPath() %>/AdminRegister"
                          method="post"
                          class="register-form"
                          id="register-form">

                        <!-- Email -->
                        <div class="form-group">

                            <label for="email">
                                <i class="zmdi zmdi-email"></i>
                            </label>

                            <input type="email"
                                   name="email"
                                   id="email"
                                   placeholder="Your Email"
                                   required>
                        </div>

                        <!-- Password -->
                        <div class="form-group">

                            <label for="pass">
                                <i class="zmdi zmdi-lock"></i>
                            </label>

                            <input type="password"
                                   name="pass"
                                   id="pass"
                                   placeholder="Password"
                                   required>
                        </div>

                        <!-- Confirm Password -->
                        <div class="form-group">

                            <label for="re_pass">
                                <i class="zmdi zmdi-lock-outline"></i>
                            </label>

                            <input type="password"
                                   name="re_pass"
                                   id="re_pass"
                                   placeholder="Repeat your password"
                                   required>
                        </div>

                        <!-- Terms and Conditions -->
                        <div class="form-group">

                            <input type="checkbox"
                                   name="agree-term"
                                   id="agree-term"
                                   required>

                            <label for="agree-term"
                                   class="label-agree-term">

                                I agree to all statements in

                                <a href="#" class="term-service">
                                    Terms of Service
                                </a>

                            </label>
                        </div>

                        <!-- Submit Button -->
                        <div class="form-group form-button">

                            <input type="submit"
                                   name="signup"
                                   id="signup"
                                   class="form-submit"
                                   value="Register">

                        </div>

                    </form>

                </div>

                <!-- Registration Image -->
                <div class="signup-image">

                    <figure>
                        <img src="img/signup-image.jpg"
                             alt="Sign up image">
                    </figure>

                    <a href="adminLogin.jsp"
                       class="signup-image-link">
                        I am already a member
                    </a>

                </div>

            </div>

        </div>

    </section>

    <!-- JavaScript Libraries -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

    <!-- Password Confirmation Validation -->
    <script>
        document.getElementById("register-form").addEventListener("submit", function(event) {

            var password = document.getElementById("pass").value;
            var confirmPassword = document.getElementById("re_pass").value;

            if (password !== confirmPassword) {
                alert("Password and Confirm Password do not match.");
                event.preventDefault();
                return;
            }
        });
    </script>

</body>
</html>

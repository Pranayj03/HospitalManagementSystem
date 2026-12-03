
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Hospital Management System - Admin Login</title>

    <!-- Material Design Icons -->
    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/fonts/material-icon/css/material-design-iconic-font.min.css">

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/register.css">

    <style>
        body {
            background-image: url("<%= request.getContextPath() %>/img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
        }

        .img-rounded {
            height: 100%;
            width: 100%;
        }

        h1 {
            color: white;
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>

<body>

    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-md navbar-light bg-light">

        <a href="<%= request.getContextPath() %>/index.jsp"
           class="navbar-brand">

            <img src="<%= request.getContextPath() %>/img/2855.jpeg"
                 height="30"
                 width="100"
                 alt="Hospital Management System">
        </a>

        <button type="button"
                class="navbar-toggler"
                data-toggle="collapse"
                data-target="#navbarCollapse"
                aria-controls="navbarCollapse"
                aria-expanded="false"
                aria-label="Toggle navigation">

            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarCollapse">

            <div class="navbar-nav ml-auto" style="margin-right: 30px;">

                <a class="nav-link"
                   href="<%= request.getContextPath() %>/index.jsp">
                    Home
                </a>

                <a class="nav-link"
                   href="<%= request.getContextPath() %>/adminLogin.jsp">
                    Admin
                </a>

            </div>
        </div>
    </nav>

    <!-- Page Heading -->
    <div>
        <h1>
            <b>Hospital Management System</b>
        </h1>
    </div>

    <!-- Admin Login Form -->
    <section class="sign-in">

        <div class="container">

            <div class="signin-content">

                <!-- Login Image -->
                <div class="signin-image">

                    <figure>
                        <img src="<%= request.getContextPath() %>/img/signin-image.jpg"
                             alt="Admin Login">
                    </figure>

                    <a href="<%= request.getContextPath() %>/adminRegister.jsp"
                       class="signup-image-link">
                        Create an account
                    </a>

                </div>

                <!-- Login Form -->
                <div class="signin-form">

                    <h2 class="form-title">Sign in</h2>

                    <form action="<%= request.getContextPath() %>/AdminLogin"
                          method="post"
                          class="register-form"
                          id="login-form">

                        <div class="form-group">

                            <label for="your_name">
                                <i class="zmdi zmdi-account material-icons-name"></i>
                            </label>

                            <input type="text"
                                   name="your_name"
                                   id="your_name"
                                   placeholder="User Name"
                                   required
                                   autocomplete="username">

                        </div>

                        <div class="form-group">

                            <label for="your_pass">
                                <i class="zmdi zmdi-lock"></i>
                            </label>

                            <input type="password"
                                   name="your_pass"
                                   id="your_pass"
                                   placeholder="Password"
                                   required
                                   autocomplete="current-password">

                        </div>

                        <div class="form-group">

                            <input type="checkbox"
                                   name="remember-me"
                                   id="remember-me"
                                   class="agree-term"
                                   value="yes">

                            <label for="remember-me"
                                   class="label-agree-term">
                                <span><span></span></span>
                                Remember me
                            </label>

                        </div>

                        <div class="form-group form-button">

                            <input type="submit"
                                   name="signin"
                                   id="signin"
                                   class="form-submit"
                                   value="Log in">

                        </div>

                    </form>

                </div>

            </div>
        </div>

    </section>

    <!-- JavaScript -->
    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

</body>
</html>


<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Hospital Management System - User Login</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet"
          href="css/style.css"
          type="text/css">

    <style>

        body {
            background-image: url("img/Medical.jpg");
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

        .navbar-brand img {
            object-fit: contain;
        }

        #formContent h2 {
            text-align: center;
            margin: 20px 0;
        }

        .login-input {
            width: 85%;
            margin: 10px auto;
            display: block;
        }

        .login-button {
            width: 85%;
            margin: 15px auto;
            display: block;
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

                <a class="nav-link" href="index.jsp">
                    Home
                </a>

                <a class="nav-link" href="adminLogin.jsp">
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


    <!-- User Login Form -->

    <div class="wrapper fadeInDown">

        <div id="formContent">

            <!-- Login Heading -->

            <h2>User Login</h2>

            <!-- Login Form -->

            <form action="<%=request.getContextPath()%>/UserLogin"
                  method="post"
                  accept-charset="UTF-8">

                <!-- Username -->

                <input type="text"
                       id="username"
                       class="fadeIn second login-input"
                       name="username"
                       placeholder="Username"
                       autocomplete="username"
                       required>

                <!-- Password -->

                <input type="password"
                       id="password"
                       class="fadeIn third login-input"
                       name="password"
                       placeholder="Password"
                       autocomplete="current-password"
                       required>

                <!-- Login Button -->

                <input type="submit"
                       class="fadeIn fourth login-button"
                       value="Log In">

            </form>


            <!-- Create Account -->

            <div id="formFooter">

                <a class="underlineHover"
                   href="userRegister.jsp">

                    Create Account

                </a>

            </div>

        </div>

    </div>


    <!-- JavaScript Libraries -->

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

</body>

</html>

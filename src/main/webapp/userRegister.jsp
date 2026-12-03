
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Hospital Management System</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet"
          href="<%=request.getContextPath()%>/css/style.css"
          type="text/css">

    <style>
        body {
            background-image: url("<%=request.getContextPath()%>/img/Medical.jpg");
            background-color: #cccccc;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
        }

        h1 {
            color: white;
            text-align: center;
            margin-top: 25px;
        }

        .navbar-brand img {
            object-fit: contain;
        }
    </style>
</head>

<body>

    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-md navbar-light bg-light">

        <a href="<%=request.getContextPath()%>/index.jsp"
           class="navbar-brand">

            <img src="<%=request.getContextPath()%>/img/2855.jpeg"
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

            <ul class="navbar-nav ml-auto">

                <li class="nav-item">
                    <a class="nav-link"
                       href="<%=request.getContextPath()%>/index.jsp">
                        Home
                    </a>
                </li>

                <!-- Admin Menu -->
                <li class="nav-item dropdown">

                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="adminDropdown"
                       role="button"
                       data-toggle="dropdown"
                       aria-haspopup="true"
                       aria-expanded="false">

                        Admin
                    </a>

                    <div class="dropdown-menu"
                         aria-labelledby="adminDropdown">

                        <a class="dropdown-item"
                           href="<%=request.getContextPath()%>/adminRegister.jsp">
                            Register
                        </a>

                        <a class="dropdown-item"
                           href="<%=request.getContextPath()%>/adminLogin.jsp">
                            Login
                        </a>

                    </div>
                </li>

            </ul>
        </div>
    </nav>

    <!-- Page Heading -->
    <div class="container">
        <h1>
            <b>Hospital Management System</b>
        </h1>
    </div>

    <!-- User Login Form -->
    <div class="wrapper fadeInDown">

        <div id="formContent">

            <h2>User Login</h2>

            <div class="fadeIn first">
                <i class="fa fa-user-circle fa-3x" aria-hidden="true"></i>
            </div>

            <form action="<%=request.getContextPath()%>/UserLogin"
                  method="post">

                <input type="text"
                       id="username"
                       class="fadeIn second"
                       name="username"
                       placeholder="Enter Username"
                       required>

                <input type="password"
                       id="password"
                       class="fadeIn third"
                       name="password"
                       placeholder="Enter Password"
                       required>

                <input type="submit"
                       class="fadeIn fourth"
                       value="Log In">

            </form>

            <div id="formFooter">
                <a class="underlineHover"
                   href="<%=request.getContextPath()%>/index.jsp">
                    Home
                </a>
            </div>

        </div>
    </div>

    <!-- JavaScript -->
    <script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>

    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

</body>
</html>

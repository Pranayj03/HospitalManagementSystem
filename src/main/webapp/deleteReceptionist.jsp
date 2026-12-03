```jsp
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="Database.DatabaseConnection"%>
<%@page import="javax.servlet.RequestDispatcher"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Delete Receptionist</title>
</head>
<body>

<%
    String mob = request.getParameter("mob");

    Connection con = null;
    Statement stmt = null;

    try {
        con = DatabaseConnection.initializeDatabase();
        stmt = con.createStatement();

        String query = "DELETE FROM receptionist WHERE mobile = '" + mob + "'";
        stmt.executeUpdate(query);

        RequestDispatcher rd = request.getRequestDispatcher("AdminHome.jsp");
        rd.forward(request, response);

    } catch (Exception e) {
        e.printStackTrace();
        out.println("Error deleting receptionist: " + e.getMessage());
    } finally {
        if (con != null) {
            con.close();
        }
    }
%>

</body>
</html>
```
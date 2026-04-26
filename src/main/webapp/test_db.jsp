<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Database Connection</title>
    <style>
        body { font-family: Arial; padding: 20px; }
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
    </style>
</head>
<body>
    <h1>Database Connection Test</h1>
    
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            out.println("<p class='success'>✅ MySQL Driver loaded!</p>");
            
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/CollegeFeeDB?useSSL=false", "root", "");
            out.println("<p class='success'>✅ Connected to database!</p>");
            
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM FeePayments");
            
            out.println("<h2>Records in database:</h2>");
            out.println("<table border='1'><tr><th>ID</th><th>StudentID</th><th>Name</th><th>Date</th><th>Amount</th><th>Status</th></tr>");
            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getInt("PaymentID") + "</td>");
                out.println("<td>" + rs.getInt("StudentID") + "</td>");
                out.println("<td>" + rs.getString("StudentName") + "</td>");
                out.println("<td>" + rs.getDate("PaymentDate") + "</td>");
                out.println("<td>" + rs.getDouble("Amount") + "</td>");
                out.println("<td>" + rs.getString("Status") + "</td>");
                out.println("</tr>");
            }
            out.println("</table>");
            
            conn.close();
        } catch (Exception e) {
            out.println("<p class='error'>❌ Error: " + e.getMessage() + "</p>");
            out.println("<p>Make sure:</p>");
            out.println("<ul>");
            out.println("<li>MySQL is running</li>");
            out.println("<li>Database 'CollegeFeeDB' exists</li>");
            out.println("<li>Table 'FeePayments' exists</li>");
            out.println("<li>JAR file is in WEB-INF/lib</li>");
            out.println("</ul>");
        }
    %>
    
    <br><a href="index.jsp">Back to Home</a>
</body>
</html>
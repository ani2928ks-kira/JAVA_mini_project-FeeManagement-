<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Simple DB Test</title>
</head>
<body>
    <h2>Database Test</h2>
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            out.println("Step 1: Driver loaded<br>");
            
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/CollegeFeeDB?useSSL=false", "root", "");
            out.println("Step 2: Connected to database<br>");
            
            Statement stmt = conn.createStatement();
            String sql = "INSERT INTO FeePayments (StudentID, StudentName, PaymentDate, Amount, Status) VALUES (999, 'Quick Test', CURDATE(), 1000, 'Paid')";
            int result = stmt.executeUpdate(sql);
            out.println("Step 3: Insert successful! Rows: " + result + "<br>");
            
            conn.close();
            out.println("<h3 style='color:green'>✅ ALL TESTS PASSED! Database is working!</h3>");
        } catch (Exception e) {
            out.println("<h3 style='color:red'>❌ ERROR: " + e.getMessage() + "</h3>");
            out.println("<pre>");
            e.printStackTrace(new java.io.PrintWriter(out));
            out.println("</pre>");
        }
    %>
    <br>
    <a href="index.jsp">Back to Home</a>
</body>
</html>
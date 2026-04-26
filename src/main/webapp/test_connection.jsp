<%@ page import="java.sql.*" %>
<%@ page import="java.io.PrintWriter" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Diagnostic Tool</title>
    <style>
        body { font-family: Arial; padding: 20px; background: #f0f0f0; }
        .container { max-width: 900px; margin: auto; background: white; padding: 20px; border-radius: 10px; }
        .success { color: green; font-weight: bold; padding: 10px; background: #d4edda; margin: 5px 0; border-radius: 5px; }
        .error { color: red; font-weight: bold; padding: 10px; background: #f8d7da; margin: 5px 0; border-radius: 5px; }
        .info { color: blue; padding: 10px; background: #d1ecf1; margin: 5px 0; border-radius: 5px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        .test-section { margin: 20px 0; padding: 15px; border: 1px solid #ddd; border-radius: 5px; }
        h3 { margin-top: 0; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔧 Database Connection Diagnostic Tool</h1>
        
        <!-- Test 1: MySQL Driver -->
        <div class="test-section">
            <h3>Test 1: Checking MySQL JDBC Driver</h3>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    out.println("<div class='success'>✅ MySQL JDBC Driver found and registered!</div>");
                } catch (ClassNotFoundException e) {
                    out.println("<div class='error'>❌ MySQL JDBC Driver NOT found!</div>");
                    out.println("<div class='info'>Solution: Download mysql-connector-java-8.0.33.jar and place it in WEB-INF/lib folder</div>");
                }
            %>
        </div>
        
        <!-- Test 2: Check if MySQL is running -->
        <div class="test-section">
            <h3>Test 2: Checking MySQL Server Connection</h3>
            <%
                String[] testUrls = {
                    "jdbc:mysql://localhost:3306/?useSSL=false",
                    "jdbc:mysql://127.0.0.1:3306/?useSSL=false",
                    "jdbc:mysql://localhost:3306/?useSSL=false&allowPublicKeyRetrieval=true"
                };
                boolean connected = false;
                String workingUrl = "";
                
                for (String url : testUrls) {
                    try {
                        Connection conn = DriverManager.getConnection(url, "root", "");
                        conn.close();
                        connected = true;
                        workingUrl = url;
                        out.println("<div class='success'>✅ Successfully connected to MySQL at: " + url + "</div>");
                        break;
                    } catch (SQLException e) {
                        // Continue to next URL
                    }
                }
                
                if (!connected) {
                    out.println("<div class='error'>❌ Cannot connect to MySQL Server!</div>");
                    out.println("<div class='info'>Possible solutions:<br>");
                    out.println("1. Start MySQL service<br>");
                    out.println("2. Check if MySQL is installed<br>");
                    out.println("3. Verify username/password (current: root / empty password)<br>");
                    out.println("4. Try password 'root' or your MySQL password</div>");
                }
            %>
        </div>
        
        <!-- Test 3: Check Database -->
        <div class="test-section">
            <h3>Test 3: Checking CollegeFeeDB Database</h3>
            <%
                try {
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/?useSSL=false", "root", "");
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SHOW DATABASES LIKE 'CollegeFeeDB'");
                    
                    if (rs.next()) {
                        out.println("<div class='success'>✅ Database 'CollegeFeeDB' exists!</div>");
                    } else {
                        out.println("<div class='error'>❌ Database 'CollegeFeeDB' does NOT exist!</div>");
                        out.println("<form method='post' action=''>");
                        out.println("<input type='hidden' name='createDB' value='yes'>");
                        out.println("<button type='submit'>Click here to create database</button>");
                        out.println("</form>");
                    }
                    rs.close();
                    conn.close();
                } catch (Exception e) {
                    out.println("<div class='error'>❌ Cannot check database: " + e.getMessage() + "</div>");
                }
            %>
        </div>
        
        <!-- Test 4: Check Table -->
        <div class="test-section">
            <h3>Test 4: Checking FeePayments Table</h3>
            <%
                try {
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/CollegeFeeDB?useSSL=false", "root", "");
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SHOW TABLES LIKE 'FeePayments'");
                    
                    if (rs.next()) {
                        out.println("<div class='success'>✅ Table 'FeePayments' exists!</div>");
                        
                        // Count records
                        ResultSet countRs = stmt.executeQuery("SELECT COUNT(*) as count FROM FeePayments");
                        if (countRs.next()) {
                            out.println("<div class='info'>📊 Total records in table: " + countRs.getInt("count") + "</div>");
                        }
                        countRs.close();
                    } else {
                        out.println("<div class='error'>❌ Table 'FeePayments' does NOT exist!</div>");
                        out.println("<form method='post' action=''>");
                        out.println("<input type='hidden' name='createTable' value='yes'>");
                        out.println("<button type='submit'>Click here to create table</button>");
                        out.println("</form>");
                    }
                    rs.close();
                    conn.close();
                } catch (Exception e) {
                    out.println("<div class='error'>❌ Cannot check table: " + e.getMessage() + "</div>");
                }
            %>
        </div>
        
        <!-- Test 5: Insert Test Record -->
        <div class="test-section">
            <h3>Test 5: Insert Test Record</h3>
            <form method="post" action="">
                <input type="hidden" name="testInsert" value="yes">
                <button type="submit">Click to Test Insert Operation</button>
            </form>
            <%
                if ("yes".equals(request.getParameter("testInsert"))) {
                    try {
                        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/CollegeFeeDB?useSSL=false", "root", "");
                        String sql = "INSERT INTO FeePayments (StudentID, StudentName, PaymentDate, Amount, Status) VALUES (?, ?, ?, ?, ?)";
                        PreparedStatement pstmt = conn.prepareStatement(sql);
                        pstmt.setInt(1, 999);
                        pstmt.setString(2, "Test Student");
                        pstmt.setDate(3, new java.sql.Date(System.currentTimeMillis()));
                        pstmt.setDouble(4, 1000.00);
                        pstmt.setString(5, "Paid");
                        
                        int result = pstmt.executeUpdate();
                        if (result > 0) {
                            out.println("<div class='success'>✅ Test record inserted successfully!</div>");
                        } else {
                            out.println("<div class='error'>❌ Failed to insert test record!</div>");
                        }
                        pstmt.close();
                        conn.close();
                    } catch (Exception e) {
                        out.println("<div class='error'>❌ Insert failed: " + e.getMessage() + "</div>");
                        out.println("<div class='info'>Error details: " + e.toString() + "</div>");
                    }
                }
            %>
        </div>
        
        <!-- Test 6: Display Records -->
        <div class="test-section">
            <h3>Test 6: Current Records in Database</h3>
            <%
                try {
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/CollegeFeeDB?useSSL=false", "root", "");
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM FeePayments ORDER BY PaymentID DESC LIMIT 10");
                    
                    out.println("<table>");
                    out.println("<tr><th>PaymentID</th><th>StudentID</th><th>StudentName</th><th>PaymentDate</th><th>Amount</th><th>Status</th></tr>");
                    boolean hasData = false;
                    while (rs.next()) {
                        hasData = true;
                        out.println("<tr>");
                        out.println("<td>" + rs.getInt("PaymentID") + "</td>");
                        out.println("<td>" + rs.getInt("StudentID") + "</td>");
                        out.println("<td>" + rs.getString("StudentName") + "</td>");
                        out.println("<td>" + rs.getDate("PaymentDate") + "</td>");
                        out.println("<td>" + rs.getDouble("Amount") + "</td>");
                        out.println("<td>" + rs.getString("Status") + "</td>");
                        out.println("</tr>");
                    }
                    if (!hasData) {
                        out.println("<tr><td colspan='6' align='center'>No records found</td></tr>");
                    }
                    out.println("</table>");
                    rs.close();
                    conn.close();
                } catch (Exception e) {
                    out.println("<div class='error'>❌ Cannot display records: " + e.getMessage() + "</div>");
                }
            %>
        </div>
        
        <div class="test-section">
            <h3>System Information</h3>
            <div class='info'>
                Java Version: <%= System.getProperty("java.version") %><br>
                OS: <%= System.getProperty("os.name") %><br>
                Current Path: <%= application.getRealPath("/") %><br>
                JDBC URL Attempted: jdbc:mysql://localhost:3306/CollegeFeeDB?useSSL=false<br>
                Username: root<br>
                Password: (blank)
            </div>
        </div>
        
        <a href="index.jsp" style="display: inline-block; margin-top: 20px; padding: 10px 20px; background: #4CAF50; color: white; text-decoration: none; border-radius: 5px;">Back to Home</a>
    </div>
    
    <%
        // Handle database and table creation
        if ("yes".equals(request.getParameter("createDB"))) {
            try {
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/?useSSL=false", "root", "");
                Statement stmt = conn.createStatement();
                stmt.execute("CREATE DATABASE IF NOT EXISTS CollegeFeeDB");
                out.println("<script>alert('Database CollegeFeeDB created successfully!'); window.location='test_connection.jsp';</script>");
                conn.close();
            } catch (Exception e) {
                out.println("<script>alert('Error creating database: " + e.getMessage() + "');</script>");
            }
        }
        
        if ("yes".equals(request.getParameter("createTable"))) {
            try {
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/CollegeFeeDB?useSSL=false", "root", "");
                Statement stmt = conn.createStatement();
                String createTableSQL = "CREATE TABLE IF NOT EXISTS FeePayments (" +
                    "PaymentID INT PRIMARY KEY AUTO_INCREMENT," +
                    "StudentID INT NOT NULL," +
                    "StudentName VARCHAR(100) NOT NULL," +
                    "PaymentDate DATE NOT NULL," +
                    "Amount DECIMAL(10,2) NOT NULL," +
                    "Status VARCHAR(20) DEFAULT 'Paid'" +
                    ")";
                stmt.execute(createTableSQL);
                out.println("<script>alert('Table FeePayments created successfully!'); window.location='test_connection.jsp';</script>");
                conn.close();
            } catch (Exception e) {
                out.println("<script>alert('Error creating table: " + e.getMessage() + "');</script>");
            }
        }
    %>
</body>
</html>
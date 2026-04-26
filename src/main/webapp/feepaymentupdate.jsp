<%@ page import="com.model.FeePayment" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Fee Payment</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
        }
        h2 { text-align: center; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box;
        }
        button {
            width: 100%;
            padding: 10px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .message {
            padding: 10px;
            margin-bottom: 20px;
            border-radius: 5px;
            text-align: center;
        }
        .success { background: #d4edda; color: #155724; }
        .error { background: #f8d7da; color: #721c24; }
        .search-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .back-link { display: block; text-align: center; margin-top: 20px; color: #667eea; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Update Fee Payment</h2>
        
        <% if(request.getAttribute("message") != null) { %>
            <div class="message <%= request.getAttribute("messageType") %>">
                <%= request.getAttribute("message") %>
            </div>
        <% } %>
        
        <div class="search-section">
            <h3>Search Payment by ID</h3>
            <form action="UpdateFeePaymentServlet" method="get">
                <input type="number" name="id" placeholder="Enter Payment ID" required>
                <button type="submit">Search</button>
            </form>
        </div>
        
        <% FeePayment payment = (FeePayment) request.getAttribute("payment");
           if(payment != null) { %>
            <form action="UpdateFeePaymentServlet" method="post">
                <input type="hidden" name="paymentID" value="<%= payment.getPaymentID() %>">
                
                <div class="form-group">
                    <label>Student ID:</label>
                    <input type="number" name="studentID" value="<%= payment.getStudentID() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Student Name:</label>
                    <input type="text" name="studentName" value="<%= payment.getStudentName() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Payment Date:</label>
                    <input type="date" name="paymentDate" value="<%= payment.getPaymentDate() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Amount:</label>
                    <input type="number" step="0.01" name="amount" value="<%= payment.getAmount() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Status:</label>
                    <select name="status">
                        <option value="Paid" <%= payment.getStatus().equals("Paid") ? "selected" : "" %>>Paid</option>
                        <option value="Overdue" <%= payment.getStatus().equals("Overdue") ? "selected" : "" %>>Overdue</option>
                    </select>
                </div>
                
                <button type="submit">Update Payment</button>
            </form>
        <% } %>
        
        <a href="index.jsp" class="back-link">← Back to Home</a>
    </div>
</body>
</html>
<%@ page import="com.model.FeePayment, java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>All Fee Payments</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
        }
        h2 { text-align: center; }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th { background: #667eea; color: white; }
        .status-paid { color: green; font-weight: bold; }
        .status-overdue { color: red; font-weight: bold; }
        .back-link { display: block; text-align: center; margin-top: 20px; color: #667eea; text-decoration: none; }
    </style>
</head>
<body>
    <div class="container">
        <h2>All Fee Payment Records</h2>
        
        <%
            List<FeePayment> payments = (List<FeePayment>) request.getAttribute("payments");
            if(payments != null && !payments.isEmpty()) {
        %>
        <table>
            <thead>
                <tr><th>PaymentID</th><th>StudentID</th><th>StudentName</th><th>PaymentDate</th><th>Amount</th><th>Status</th></tr>
            </thead>
            <tbody>
                <% for(FeePayment p : payments) { %>
                <tr>
                    <td><%= p.getPaymentID() %></td>
                    <td><%= p.getStudentID() %></td>
                    <td><%= p.getStudentName() %></td>
                    <td><%= p.getPaymentDate() %></td>
                    <td>₹<%= p.getAmount() %></td>
                    <td class="<%= p.getStatus().equals("Paid") ? "status-paid" : "status-overdue" %>"><%= p.getStatus() %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
            <p style="text-align: center;">No records found.</p>
        <% } %>
        
        <a href="index.jsp" class="back-link">← Back to Home</a>
    </div>
</body>
</html>
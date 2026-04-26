<%@ page import="com.model.FeePayment, java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Report Result</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        .summary {
            text-align: center;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .summary .count {
            font-size: 28px;
            font-weight: bold;
            color: #667eea;
        }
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
        th {
            background: #667eea;
            color: white;
            position: sticky;
            top: 0;
        }
        tr:hover {
            background: #f5f5f5;
        }
        .status-paid {
            color: #28a745;
            font-weight: bold;
        }
        .status-overdue {
            color: #dc3545;
            font-weight: bold;
        }
        .back-link {
            display: inline-block;
            text-align: center;
            margin-top: 20px;
            margin-right: 15px;
            color: #667eea;
            text-decoration: none;
        }
        .button-group {
            text-align: center;
            margin-top: 25px;
        }
        .print-btn {
            background: #17a2b8;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin: 0 10px;
        }
        .print-btn:hover {
            background: #138496;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2><%= request.getAttribute("reportTitle") %></h2>
        
        <% 
            List<FeePayment> reportData = (List<FeePayment>) request.getAttribute("reportData");
            Double totalCollection = (Double) request.getAttribute("totalCollection");
            String reportType = (String) request.getAttribute("reportType");
            
            if(reportData != null) {
        %>
            <div class="summary">
                <div class="count"><%= reportData.size() %></div>
                <div>Records Found</div>
            </div>
            
            <% if(!reportData.isEmpty()) { %>
                <table>
                    <thead>
                        <tr>
                            <th>Payment ID</th>
                            <th>Student ID</th>
                            <th>Student Name</th>
                            <th>Payment Date</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for(FeePayment p : reportData) { %>
                            <tr>
                                <td><%= p.getPaymentID() %></td>
                                <td><%= p.getStudentID() %></td>
                                <td><%= p.getStudentName() %></td>
                                <td><%= p.getPaymentDate() %></td>
                                <td>₹ <%= String.format("%,.2f", p.getAmount()) %></td>
                                <td class="<%= p.getStatus().equals("Paid") ? "status-paid" : "status-overdue" %>">
                                    <%= p.getStatus().equals("Paid") ? "✅ Paid" : "⚠️ Overdue" %>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <p style="text-align: center; color: #666; padding: 40px;">No records found.</p>
            <% } %>
        <% } else if(totalCollection != null) { %>
            <div class="summary">
                <div class="count">₹ <%= String.format("%,.2f", totalCollection) %></div>
                <div>Total Collection from <%= request.getAttribute("startDate") %> to <%= request.getAttribute("endDate") %></div>
            </div>
        <% } %>
        
        <div class="button-group">
            <button onclick="window.print()" class="print-btn">🖨️ Print Report</button>
            <a href="reports.jsp" class="back-link">← Back to Reports</a>
            <a href="index.jsp" class="back-link">← Back to Home</a>
        </div>
    </div>
</body>
</html>
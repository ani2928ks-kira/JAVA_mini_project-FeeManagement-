<%@ page import="com.dao.FeePaymentDAO, com.model.FeePayment, java.util.List, java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Delete Fee Payment</title>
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
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        
        /* Search Bar Styles */
        .search-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 25px;
            border: 1px solid #e0e0e0;
        }
        .search-title {
            font-size: 18px;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 15px;
        }
        .search-box {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            align-items: center;
        }
        .search-box input {
            flex: 1;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        .search-box select {
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            background: white;
        }
        .search-box button {
            padding: 12px 25px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
        }
        .search-box button:hover {
            background: #5a67d8;
        }
        .clear-btn {
            background: #6c757d !important;
        }
        .clear-btn:hover {
            background: #5a6268 !important;
        }
        
        /* Table Styles */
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
        .delete-btn {
            background: #dc3545;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            font-size: 12px;
            border: none;
            cursor: pointer;
        }
        .delete-btn:hover {
            background: #c82333;
        }
        .message {
            padding: 10px;
            margin-bottom: 20px;
            border-radius: 5px;
            text-align: center;
        }
        .success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .info {
            background: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }
        .no-results {
            text-align: center;
            padding: 40px;
            color: #666;
            font-size: 16px;
        }
        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #667eea;
            text-decoration: none;
        }
        .result-count {
            margin-top: 10px;
            font-size: 14px;
            color: #666;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Delete Fee Payment</h2>
        
        <% 
            String message = (String) request.getAttribute("message");
            String messageType = (String) request.getAttribute("messageType");
            if(message != null && !message.isEmpty()) {
        %>
            <div class="message <%= messageType %>">
                <%= message %>
            </div>
        <% } %>
        
        <!-- Search Bar Section -->
        <div class="search-section">
            <div class="search-title">🔍 Search Payment Records</div>
            <form method="get" action="DeleteFeePaymentServlet">
                <div class="search-box">
                    <input type="text" name="searchId" placeholder="Search by Payment ID" value="<%= request.getParameter("searchId") != null ? request.getParameter("searchId") : "" %>">
                    <input type="text" name="searchName" placeholder="Search by Student Name" value="<%= request.getParameter("searchName") != null ? request.getParameter("searchName") : "" %>">
                    <select name="searchStatus">
                        <option value="">All Status</option>
                        <option value="Paid" <%= "Paid".equals(request.getParameter("searchStatus")) ? "selected" : "" %>>Paid</option>
                        <option value="Overdue" <%= "Overdue".equals(request.getParameter("searchStatus")) ? "selected" : "" %>>Overdue</option>
                    </select>
                    <button type="submit">Search</button>
                    <a href="DeleteFeePaymentServlet" class="clear-btn" style="padding: 12px 25px; background: #6c757d; color: white; text-decoration: none; border-radius: 5px;">Clear</a>
                </div>
            </form>
        </div>
        
        <%
            FeePaymentDAO dao = new FeePaymentDAO();
            List<FeePayment> allPayments = dao.getAllPayments();
            List<FeePayment> filteredPayments = new ArrayList<>();
            
            // Get search parameters
            String searchId = request.getParameter("searchId");
            String searchName = request.getParameter("searchName");
            String searchStatus = request.getParameter("searchStatus");
            
            // Filter payments based on search criteria
            if ((searchId != null && !searchId.trim().isEmpty()) || 
                (searchName != null && !searchName.trim().isEmpty()) || 
                (searchStatus != null && !searchStatus.trim().isEmpty())) {
                
                for (FeePayment p : allPayments) {
                    boolean match = true;
                    
                    if (searchId != null && !searchId.trim().isEmpty()) {
                        try {
                            int id = Integer.parseInt(searchId.trim());
                            if (p.getPaymentID() != id) match = false;
                        } catch (NumberFormatException e) {
                            match = false;
                        }
                    }
                    
                    if (match && searchName != null && !searchName.trim().isEmpty()) {
                        if (!p.getStudentName().toLowerCase().contains(searchName.trim().toLowerCase())) {
                            match = false;
                        }
                    }
                    
                    if (match && searchStatus != null && !searchStatus.trim().isEmpty()) {
                        if (!p.getStatus().equals(searchStatus)) {
                            match = false;
                        }
                    }
                    
                    if (match) {
                        filteredPayments.add(p);
                    }
                }
            } else {
                filteredPayments = allPayments;
            }
        %>
        
        <div class="result-count">
            Showing <%= filteredPayments.size() %> of <%= allPayments.size() %> records
        </div>
        
        <% if(filteredPayments != null && !filteredPayments.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>Payment ID</th>
                        <th>Student ID</th>
                        <th>Student Name</th>
                        <th>Payment Date</th>
                        <th>Amount</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(FeePayment p : filteredPayments) { %>
                    <tr>
                        <td><%= p.getPaymentID() %></td>
                        <td><%= p.getStudentID() %></td>
                        <td><%= p.getStudentName() %></td>
                        <td><%= p.getPaymentDate() %></td>
                        <td>₹<%= p.getAmount() %></td>
                        <td style="color: <%= p.getStatus().equals("Paid") ? "green" : "red" %>; font-weight: bold;">
                            <%= p.getStatus() %>
                        </td>
                        <td>
                            <a href="DeleteFeePaymentServlet?id=<%= p.getPaymentID() %>" 
                               class="delete-btn" 
                               onclick="return confirm('Are you sure you want to delete payment #<%= p.getPaymentID() %> for <%= p.getStudentName() %>?')">Delete</a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div class="no-results">
                <p>🔍 No payment records found matching your search criteria.</p>
                <p><a href="DeleteFeePaymentServlet">Click here to clear search and view all records</a></p>
            </div>
        <% } %>
        
        <a href="index.jsp" class="back-link">← Back to Home</a>
    </div>
</body>
</html>
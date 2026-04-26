<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Reports Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
            min-height: 100vh;
        }
        .container {
            max-width: 900px;
            margin: 50px auto;
            background: white;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.2);
            animation: fadeIn 0.5s ease-in;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
            font-size: 28px;
        }
        .report-card {
            background: #f8f9fa;
            padding: 25px;
            margin-bottom: 25px;
            border-radius: 12px;
            border-left: 5px solid #667eea;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .report-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .report-title {
            font-size: 20px;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .report-desc {
            color: #666;
            font-size: 14px;
            margin-bottom: 15px;
        }
        .report-form {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #e0e0e0;
        }
        .form-group {
            display: inline-block;
            margin-right: 15px;
            margin-bottom: 10px;
        }
        .form-group label {
            display: inline-block;
            width: 80px;
            font-weight: 600;
            color: #555;
        }
        input {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
        }
        button {
            background: #667eea;
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: background 0.2s;
        }
        button:hover {
            background: #5a67d8;
        }
        .view-btn {
            display: inline-block;
            background: #28a745;
            color: white;
            padding: 10px 25px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            transition: background 0.2s;
        }
        .view-btn:hover {
            background: #218838;
        }
        .back-link {
            display: block;
            text-align: center;
            margin-top: 30px;
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
        }
        .back-link:hover {
            text-decoration: underline;
        }
        hr {
            margin: 20px 0;
            border: none;
            border-top: 1px solid #e0e0e0;
        }
        .badge {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
            margin-left: 10px;
        }
        .badge-paid {
            background: #28a745;
            color: white;
        }
        .badge-overdue {
            background: #dc3545;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>📊 Reports Dashboard</h2>
        
        <!-- Report 1: Paid Students -->
        <div class="report-card">
            <div class="report-title">
                ✅ Paid Students List
                <span class="badge badge-paid">Current</span>
            </div>
            <div class="report-desc">
                View all students who have successfully paid their fees
            </div>
            <a href="ReportServlet?type=paid" class="view-btn">✅ View Paid Students</a>
        </div>
        
        <!-- Report 2: Overdue Payments -->
        <div class="report-card">
            <div class="report-title">
                ⚠️ Overdue Payments
                <span class="badge badge-overdue">Action Required</span>
            </div>
            <div class="report-desc">
                View all students with overdue fee payments
            </div>
            <a href="ReportServlet?type=overdue" class="view-btn">⚠️ View Overdue Students</a>
        </div>
        
        <!-- Report 3: Unpaid Students (Date Range) -->
        <div class="report-card">
            <div class="report-title">
                🔍 Unpaid Students
            </div>
            <div class="report-desc">
                Find students who haven't paid fees in a specific period
            </div>
            <div class="report-form">
                <form action="ReportCriteriaServlet" method="post">
                    <input type="hidden" name="reportType" value="unpaid">
                    <div class="form-group">
                        <label>Start Date:</label>
                        <input type="date" name="startDate" required>
                    </div>
                    <div class="form-group">
                        <label>End Date:</label>
                        <input type="date" name="endDate" required>
                    </div>
                    <button type="submit">🔍 Generate</button>
                </form>
            </div>
        </div>
        
        <!-- Report 4: Total Collection -->
        <div class="report-card">
            <div class="report-title">
                💰 Total Collection
            </div>
            <div class="report-desc">
                View total fee collection over a date range
            </div>
            <div class="report-form">
                <form action="ReportCriteriaServlet" method="post">
                    <input type="hidden" name="reportType" value="collection">
                    <div class="form-group">
                        <label>Start Date:</label>
                        <input type="date" name="startDate" required>
                    </div>
                    <div class="form-group">
                        <label>End Date:</label>
                        <input type="date" name="endDate" required>
                    </div>
                    <button type="submit">💰 Generate</button>
                </form>
            </div>
        </div>
        
        <hr>
        
        <!-- Report 5: All Students Payment Status -->
        <div class="report-card">
            <div class="report-title">
                📋 Complete Payment Status
            </div>
            <div class="report-desc">
                View all students with their payment status (Paid/Overdue)
            </div>
            <a href="ReportServlet?type=all" class="view-btn" style="background: #17a2b8;">📋 View All Students</a>
        </div>
        
        <a href="index.jsp" class="back-link">← Back to Home</a>
    </div>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Fee Payment</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
            min-height: 100vh;
        }
        .container {
            max-width: 550px;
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
        h2:before {
            content: "📅 ";
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
            font-size: 14px;
        }
        input, select {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 15px;
            transition: all 0.3s ease;
            font-family: inherit;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        /* Date picker input styling */
        .date-input {
            cursor: pointer;
            background-color: white;
        }
        button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }
        .message {
            padding: 12px;
            margin-bottom: 25px;
            border-radius: 8px;
            text-align: center;
            font-weight: 500;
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
        .back-link {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.2s;
        }
        .back-link:hover {
            color: #5a67d8;
            text-decoration: underline;
        }
        .date-note {
            margin-top: 8px;
            font-size: 12px;
            color: #888;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        .date-note:before {
            content: "💡";
        }
        /* Custom calendar styling */
        .flatpickr-calendar {
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        .flatpickr-month {
            background: #667eea;
            border-radius: 12px 12px 0 0;
        }
        .flatpickr-current-month .flatpickr-monthDropdown-months {
            background: white;
            border-radius: 5px;
        }
        .flatpickr-day.selected {
            background: #667eea;
            border-color: #667eea;
        }
        .flatpickr-day.today {
            border-color: #764ba2;
        }
    </style>
    <!-- Flatpickr - Beautiful Calendar Library -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
    <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
</head>
<body>
    <div class="container">
        <h2>Add New Fee Payment</h2>
        
        <% 
            String message = (String) request.getAttribute("message");
            String messageType = (String) request.getAttribute("messageType");
            if(message != null && !message.isEmpty()) {
        %>
            <div class="message <%= "success".equals(messageType) ? "success" : "error" %>">
                <%= message %>
            </div>
        <% } %>
        
        <form action="AddFeePaymentServlet" method="post">
            <div class="form-group">
                <label>👨‍🎓 Student ID:</label>
                <input type="number" name="studentID" required placeholder="Enter Student ID">
            </div>
            
            <div class="form-group">
                <label>👤 Student Name:</label>
                <input type="text" name="studentName" required placeholder="Enter Student Name">
            </div>
            
            <div class="form-group">
                <label>📅 Payment Date:</label>
                <input type="text" name="paymentDate" id="datePicker" class="date-input" required placeholder="Select date" readonly>
                <div class="date-note">
                    Click to open beautiful calendar - Easily pick any date
                </div>
            </div>
            
            <div class="form-group">
                <label>💰 Amount:</label>
                <input type="number" step="0.01" name="amount" required placeholder="Enter Amount">
            </div>
            
            <div class="form-group">
                <label>📊 Status:</label>
                <select name="status">
                    <option value="Paid">✅ Paid</option>
                    <option value="Overdue">⚠️ Overdue</option>
                </select>
            </div>
            
            <button type="submit">💾 Add Payment</button>
        </form>
        
        <a href="index.jsp" class="back-link">← Back to Home</a>
    </div>
    
    <script>
        // Initialize beautiful calendar
        flatpickr("#datePicker", {
            dateFormat: "Y-m-d",
            defaultDate: "today",
            allowInput: false,
            disableMobile: true,
            animate: true,
            theme: "light",
            prevArrow: "<svg width='14' height='14' viewBox='0 0 24 24'><path d='M15 18l-6-6 6-6' fill='none' stroke='currentColor' stroke-width='2'/></svg>",
            nextArrow: "<svg width='14' height='14' viewBox='0 0 24 24'><path d='M9 18l6-6-6-6' fill='none' stroke='currentColor' stroke-width='2'/></svg>",
            onChange: function(selectedDates, dateStr, instance) {
                console.log("Date selected: " + dateStr);
            }
        });
    </script>
</body>
</html>
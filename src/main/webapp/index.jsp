<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Alvas Institute Of Engineering And Technology - Fee Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            /* Use image from your folder - CHANGE THE FILENAME TO YOUR IMAGE */
            background-image: url('images/college-bg.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            position: relative;
        }
        
        /* Dark overlay to make text readable */
        body::before {
            content: "";
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.55);
            z-index: 0;
        }
        
        /* Background Watermark Logo */
        .watermark {
            position: fixed;
            bottom: 20px;
            right: 20px;
            opacity: 0.15;
            z-index: 1;
            pointer-events: none;
        }
        
        .watermark img {
            width: 200px;
            height: auto;
        }
        
        /* Header without Logo */
        .header {
            text-align: center;
            padding: 30px 20px 20px 20px;
            color: white;
            position: relative;
            z-index: 2;
        }
        
        .header h1 {
            font-size: 32px;
            margin: 0;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
        }
        
        .header p {
            font-size: 18px;
            margin: 10px 0 0 0;
            opacity: 0.95;
        }
        
        /* College Info Section */
        .college-info {
            background: rgba(255,255,255,0.15);
            border-radius: 10px;
            padding: 20px;
            margin: 20px auto;
            max-width: 900px;
            color: white;
            text-align: center;
            backdrop-filter: blur(10px);
            position: relative;
            z-index: 2;
        }
        
        .college-info h2 {
            margin: 0 0 10px 0;
            font-size: 24px;
        }
        
        .college-info p {
            margin: 10px 0;
            line-height: 1.6;
            font-size: 16px;
        }
        
        .college-info .mission {
            font-style: italic;
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid rgba(255,255,255,0.3);
        }
        
        /* College Fee Card */
        .fee-card {
            background: rgba(255,255,255,0.95);
            border-radius: 10px;
            padding: 20px 30px;
            text-align: center;
            max-width: 400px;
            margin: 20px auto;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            position: relative;
            z-index: 2;
        }
        
        .fee-card h3 {
            color: #667eea;
            margin: 0 0 10px 0;
            font-size: 22px;
        }
        
        .fee-card .amount {
            font-size: 36px;
            font-weight: bold;
            color: #333;
        }
        
        .fee-card .subtitle {
            font-size: 14px;
            color: #666;
            margin-top: 10px;
        }
        
        .container {
            max-width: 1200px;
            margin: 20px auto;
            background: rgba(255,255,255,0.95);
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            position: relative;
            z-index: 2;
        }
        
        .menu {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }
        
        .menu-card {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
            text-decoration: none;
            color: #333;
            transition: transform 0.3s;
            display: block;
        }
        
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        
        .menu-card h3 {
            margin: 10px 0;
            color: #667eea;
        }
        
        .important-notes {
            background: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 15px;
            margin-top: 30px;
            border-radius: 5px;
        }
        
        .important-notes h4 {
            margin: 0 0 10px 0;
            color: #856404;
        }
        
        .important-notes ul {
            margin: 0;
            padding-left: 20px;
            color: #856404;
        }
        
        .important-notes li {
            margin: 5px 0;
        }
        
        footer {
            text-align: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #ddd;
            color: #666;
            font-size: 12px;
        }
    </style>
</head>
<body>
    
    <!-- Background Watermark Logo (Optional - Remove if you don't want watermark) -->
    <div class="watermark">
        <img src="alvas-org-logo-white.png" alt="Alva's Logo">
    </div>
    
    <!-- Header without Logo -->
    <div class="header">
        <h1>🏫 Alvas Institute Of Engineering And Technology</h1>
        <p>College Fee Payment Management System</p>
    </div>
    
    <!-- College Information Section -->
    <div class="college-info">
        <h2>📖 About Alvas Institute Of Engineering And Technology</h2>
        <p>
            Alvas Institute of Engineering and Technology (AIET) is a premier engineering college 
            established with a vision to provide quality technical education. Affiliated to 
            Visvesvaraya Technological University (VTU), AIET offers various undergraduate and 
            postgraduate programs in engineering and technology.
        </p>
        <p>
            The institution is committed to academic excellence, research, and holistic development 
            of students, preparing them to meet the challenges of the global industry.
        </p>
        <div class="mission">
            "Empowering students with knowledge, skills, and values for a brighter tomorrow"
        </div>
    </div>
    
    <!-- College Fee Card -->
    <div class="fee-card">
        <h3>🎓 College Fee Structure</h3>
        <div class="amount">₹ 5,00,000 / year</div>
        <div class="subtitle">(Payable in two installments: ₹2,50,000 per semester)</div>
    </div>
    
    <!-- White Container for Menu -->
    <div class="container">
        <div class="menu">
            <a href="feepaymentadd.jsp" class="menu-card">
                <h3>➕ Add Fee Payment</h3>
                <p>Record new fee payment</p>
            </a>
            
            <a href="feepaymentupdate.jsp" class="menu-card">
                <h3>✏️ Update Payment</h3>
                <p>Update existing payment</p>
            </a>
            
            <a href="DeleteFeePaymentServlet" class="menu-card">
                <h3>🗑️ Delete Payment</h3>
                <p>Remove payment records</p>
            </a>
            
            <a href="DisplayFeePaymentsServlet" class="menu-card">
                <h3>📋 View All Records</h3>
                <p>Display all payments</p>
            </a>
            
            <a href="reports.jsp" class="menu-card">
                <h3>📊 Reports</h3>
                <p>View various reports</p>
            </a>
        </div>
        
        <!-- Important Notes Section -->
        <div class="important-notes">
            <h4>📌 Important Payment Guidelines:</h4>
            <ul>
                <li>College fee payment deadline is 15th of every month</li>
                <li>Late payment will incur a penalty of ₹500 per month</li>
                <li>Scholarship students must submit valid documents to avail benefits</li>
                <li>For any payment-related queries, contact the Accounts Office</li>
            </ul>
        </div>
        
        <footer>
            Alvas Institute Of Engineering And Technology | College Fee Management System<br>
            <small>Moodbidri - 574227, Karnataka | Phone: 08258-123456 | Email: accounts@aiet.edu.in</small>
        </footer>
    </div>
</body>
</html>
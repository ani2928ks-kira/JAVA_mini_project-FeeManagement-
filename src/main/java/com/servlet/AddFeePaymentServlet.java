package com.servlet;

import com.dao.FeePaymentDAO;
import com.model.FeePayment;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddFeePaymentServlet")
public class AddFeePaymentServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Set response to show errors
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        String message = "";
        boolean success = false;
        
        try {
            // Get parameters
            String studentIDStr = request.getParameter("studentID");
            String studentName = request.getParameter("studentName");
            String paymentDateStr = request.getParameter("paymentDate");
            String amountStr = request.getParameter("amount");
            String status = request.getParameter("status");
            
            // DEBUG: Print to console
            System.out.println("========== DEBUG INFO ==========");
            System.out.println("Student ID: " + studentIDStr);
            System.out.println("Student Name: " + studentName);
            System.out.println("Payment Date: " + paymentDateStr);
            System.out.println("Amount: " + amountStr);
            System.out.println("Status: " + status);
            System.out.println("================================");
            
            // Validate inputs
            if (studentIDStr == null || studentIDStr.trim().isEmpty()) {
                message = "Student ID is required!";
            } else if (studentName == null || studentName.trim().isEmpty()) {
                message = "Student Name is required!";
            } else if (paymentDateStr == null || paymentDateStr.trim().isEmpty()) {
                message = "Payment Date is required!";
            } else if (amountStr == null || amountStr.trim().isEmpty()) {
                message = "Amount is required!";
            } else {
                // Parse values
                int studentID = Integer.parseInt(studentIDStr.trim());
                Date paymentDate = Date.valueOf(paymentDateStr);
                double amount = Double.parseDouble(amountStr.trim());
                
                // Create payment object
                FeePayment payment = new FeePayment();
                payment.setStudentID(studentID);
                payment.setStudentName(studentName.trim());
                payment.setPaymentDate(paymentDate);
                payment.setAmount(amount);
                payment.setStatus(status);
                
                // Save to database
                FeePaymentDAO dao = new FeePaymentDAO();
                success = dao.addPayment(payment);
                
                if (success) {
                    message = "✅ Payment added successfully!";
                } else {
                    message = "❌ Database error: Could not save payment. Check console for details.";
                }
            }
        } catch (NumberFormatException e) {
            message = "❌ Invalid number format! Student ID and Amount must be numbers.";
            System.out.println("NumberFormatException: " + e.getMessage());
        } catch (IllegalArgumentException e) {
            message = "❌ Invalid date format! Please use YYYY-MM-DD (e.g., 2024-01-15)";
            System.out.println("IllegalArgumentException: " + e.getMessage());
        } catch (Exception e) {
            message = "❌ Error: " + e.getMessage();
            System.out.println("Exception: " + e.getMessage());
            e.printStackTrace();
        }
        
        request.setAttribute("message", message);
        request.setAttribute("messageType", success ? "success" : "error");
        request.getRequestDispatcher("feepaymentadd.jsp").forward(request, response);
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("feepaymentadd.jsp");
    }
}
package com.servlet;

import com.dao.FeePaymentDAO;
import com.model.FeePayment;
import java.io.IOException;
import java.sql.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateFeePaymentServlet")
public class UpdateFeePaymentServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String id = request.getParameter("id");
        if (id != null) {
            FeePaymentDAO dao = new FeePaymentDAO();
            FeePayment payment = dao.getPaymentById(Integer.parseInt(id));
            request.setAttribute("payment", payment);
        }
        request.getRequestDispatcher("feepaymentupdate.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int paymentID = Integer.parseInt(request.getParameter("paymentID"));
            int studentID = Integer.parseInt(request.getParameter("studentID"));
            String studentName = request.getParameter("studentName");
            Date paymentDate = Date.valueOf(request.getParameter("paymentDate"));
            double amount = Double.parseDouble(request.getParameter("amount"));
            String status = request.getParameter("status");
            
            FeePayment payment = new FeePayment();
            payment.setPaymentID(paymentID);
            payment.setStudentID(studentID);
            payment.setStudentName(studentName);
            payment.setPaymentDate(paymentDate);
            payment.setAmount(amount);
            payment.setStatus(status);
            
            FeePaymentDAO dao = new FeePaymentDAO();
            boolean success = dao.updatePayment(payment);
            
            if (success) {
                request.setAttribute("message", "✅ Payment updated successfully!");
                request.setAttribute("messageType", "success");
            } else {
                request.setAttribute("message", "❌ Failed to update payment!");
                request.setAttribute("messageType", "error");
            }
        } catch (Exception e) {
            request.setAttribute("message", "❌ Error: " + e.getMessage());
            request.setAttribute("messageType", "error");
        }
        
        request.getRequestDispatcher("feepaymentupdate.jsp").forward(request, response);
    }
}
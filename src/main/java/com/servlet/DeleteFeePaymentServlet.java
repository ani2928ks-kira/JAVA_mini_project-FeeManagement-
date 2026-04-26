package com.servlet;

import com.dao.FeePaymentDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteFeePaymentServlet")
public class DeleteFeePaymentServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam != null && !idParam.trim().isEmpty()) {
            // This is a delete operation
            String message = "";
            String messageType = "error";
            
            try {
                int paymentID = Integer.parseInt(idParam);
                FeePaymentDAO dao = new FeePaymentDAO();
                boolean success = dao.deletePayment(paymentID);
                
                if (success) {
                    message = "✅ Payment #" + paymentID + " deleted successfully!";
                    messageType = "success";
                } else {
                    message = "❌ Failed to delete payment #" + paymentID + "!";
                }
            } catch (NumberFormatException e) {
                message = "❌ Invalid Payment ID!";
            } catch (Exception e) {
                message = "❌ Error: " + e.getMessage();
            }
            
            request.setAttribute("message", message);
            request.setAttribute("messageType", messageType);
        }
        
        // Pass search parameters to JSP
        String searchId = request.getParameter("searchId");
        String searchName = request.getParameter("searchName");
        String searchStatus = request.getParameter("searchStatus");
        
        if (searchId != null) request.setAttribute("searchId", searchId);
        if (searchName != null) request.setAttribute("searchName", searchName);
        if (searchStatus != null) request.setAttribute("searchStatus", searchStatus);
        
        request.getRequestDispatcher("feepaymentdelete.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
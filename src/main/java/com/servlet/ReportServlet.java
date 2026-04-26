package com.servlet;

import com.dao.FeePaymentDAO;
import com.model.FeePayment;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String type = request.getParameter("type");
        FeePaymentDAO dao = new FeePaymentDAO();
        List<FeePayment> payments = null;
        String title = "";
        
        if ("overdue".equals(type)) {
            payments = dao.getOverduePayments();
            title = "⚠️ Students with Overdue Payments";
        } else if ("paid".equals(type)) {
            payments = dao.getPaidStudents();
            title = "✅ Students Who Have Paid Fees";
        } else if ("all".equals(type)) {
            payments = dao.getAllPayments();
            title = "📋 Complete Payment Status Report";
        }
        
        request.setAttribute("reportData", payments);
        request.setAttribute("reportTitle", title);
        request.setAttribute("reportType", type);
        
        if (payments == null || payments.isEmpty()) {
            request.setAttribute("infoMessage", "No records found for this report.");
        } else {
            request.setAttribute("recordCount", payments.size());
        }
        
        request.getRequestDispatcher("report_result.jsp").forward(request, response);
    }
}
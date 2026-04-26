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

@WebServlet("/ReportCriteriaServlet")
public class ReportCriteriaServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String type = request.getParameter("reportType");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");
        
        FeePaymentDAO dao = new FeePaymentDAO();
        
        if ("unpaid".equals(type)) {
            List<FeePayment> payments = dao.getUnpaidStudentsInPeriod(startDate, endDate);
            request.setAttribute("reportData", payments);
            request.setAttribute("reportTitle", "Unpaid Students (" + startDate + " to " + endDate + ")");
        } else if ("collection".equals(type)) {
            double total = dao.getTotalCollection(startDate, endDate);
            request.setAttribute("totalCollection", total);
            request.setAttribute("reportTitle", "Total Collection");
            request.setAttribute("startDate", startDate);
            request.setAttribute("endDate", endDate);
        }
        
        request.getRequestDispatcher("report_result.jsp").forward(request, response);
    }
}
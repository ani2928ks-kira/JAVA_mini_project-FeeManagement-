package com.dao;

import com.model.FeePayment;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FeePaymentDAO {
    // Database connection settings - UPDATE THESE
    private String url = "jdbc:mysql://localhost:3306/CollegeFeeDB?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private String username = "root";
    private String password = "root123";  // CHANGE THIS IF YOU HAVE A MYSQL PASSWORD
    
    public FeePaymentDAO() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("✅ MySQL Driver loaded successfully!");
        } catch (ClassNotFoundException e) {
            System.out.println("❌ MySQL Driver NOT found: " + e.getMessage());
        }
    }
    
    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url, username, password);
    }
    
    // 1. ADD PAYMENT
    public boolean addPayment(FeePayment payment) {
        String sql = "INSERT INTO FeePayments (StudentID, StudentName, PaymentDate, Amount, Status) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, payment.getStudentID());
            pstmt.setString(2, payment.getStudentName());
            pstmt.setDate(3, payment.getPaymentDate());
            pstmt.setDouble(4, payment.getAmount());
            pstmt.setString(5, payment.getStatus());
            
            int result = pstmt.executeUpdate();
            System.out.println("✅ Payment added! Rows affected: " + result);
            return result > 0;
            
        } catch (SQLException e) {
            System.out.println("❌ Error adding payment: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // 2. UPDATE PAYMENT
    public boolean updatePayment(FeePayment payment) {
        String sql = "UPDATE FeePayments SET StudentID=?, StudentName=?, PaymentDate=?, Amount=?, Status=? WHERE PaymentID=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, payment.getStudentID());
            pstmt.setString(2, payment.getStudentName());
            pstmt.setDate(3, payment.getPaymentDate());
            pstmt.setDouble(4, payment.getAmount());
            pstmt.setString(5, payment.getStatus());
            pstmt.setInt(6, payment.getPaymentID());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 3. DELETE PAYMENT
    public boolean deletePayment(int paymentID) {
        String sql = "DELETE FROM FeePayments WHERE PaymentID=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, paymentID);
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 4. GET PAYMENT BY ID
    public FeePayment getPaymentById(int paymentID) {
        String sql = "SELECT * FROM FeePayments WHERE PaymentID=?";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, paymentID);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                FeePayment payment = new FeePayment();
                payment.setPaymentID(rs.getInt("PaymentID"));
                payment.setStudentID(rs.getInt("StudentID"));
                payment.setStudentName(rs.getString("StudentName"));
                payment.setPaymentDate(rs.getDate("PaymentDate"));
                payment.setAmount(rs.getDouble("Amount"));
                payment.setStatus(rs.getString("Status"));
                return payment;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // 5. GET ALL PAYMENTS
    public List<FeePayment> getAllPayments() {
        List<FeePayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM FeePayments ORDER BY PaymentDate DESC";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                FeePayment payment = new FeePayment();
                payment.setPaymentID(rs.getInt("PaymentID"));
                payment.setStudentID(rs.getInt("StudentID"));
                payment.setStudentName(rs.getString("StudentName"));
                payment.setPaymentDate(rs.getDate("PaymentDate"));
                payment.setAmount(rs.getDouble("Amount"));
                payment.setStatus(rs.getString("Status"));
                payments.add(payment);
            }
            System.out.println("✅ Retrieved " + payments.size() + " records");
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return payments;
    }
    
    // 6. GET OVERDUE PAYMENTS
    public List<FeePayment> getOverduePayments() {
        List<FeePayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM FeePayments WHERE Status='Overdue' ORDER BY PaymentDate DESC";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                FeePayment payment = new FeePayment();
                payment.setPaymentID(rs.getInt("PaymentID"));
                payment.setStudentID(rs.getInt("StudentID"));
                payment.setStudentName(rs.getString("StudentName"));
                payment.setPaymentDate(rs.getDate("PaymentDate"));
                payment.setAmount(rs.getDouble("Amount"));
                payment.setStatus(rs.getString("Status"));
                payments.add(payment);
            }
            System.out.println("✅ Retrieved " + payments.size() + " overdue records");
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return payments;
    }
    
    // 7. GET PAID STUDENTS (Students who have paid fees)
    public List<FeePayment> getPaidStudents() {
        List<FeePayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM FeePayments WHERE Status='Paid' ORDER BY PaymentDate DESC";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                FeePayment payment = new FeePayment();
                payment.setPaymentID(rs.getInt("PaymentID"));
                payment.setStudentID(rs.getInt("StudentID"));
                payment.setStudentName(rs.getString("StudentName"));
                payment.setPaymentDate(rs.getDate("PaymentDate"));
                payment.setAmount(rs.getDouble("Amount"));
                payment.setStatus(rs.getString("Status"));
                payments.add(payment);
            }
            System.out.println("✅ Retrieved " + payments.size() + " paid students");
            
        } catch (SQLException e) {
            System.out.println("❌ Error getting paid students: " + e.getMessage());
            e.printStackTrace();
        }
        return payments;
    }
    
    // 8. GET UNPAID STUDENTS IN PERIOD
    public List<FeePayment> getUnpaidStudentsInPeriod(String startDate, String endDate) {
        List<FeePayment> payments = new ArrayList<>();
        String sql = "SELECT * FROM FeePayments WHERE PaymentDate BETWEEN ? AND ? AND Status='Overdue' ORDER BY PaymentDate DESC";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, startDate);
            pstmt.setString(2, endDate);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                FeePayment payment = new FeePayment();
                payment.setPaymentID(rs.getInt("PaymentID"));
                payment.setStudentID(rs.getInt("StudentID"));
                payment.setStudentName(rs.getString("StudentName"));
                payment.setPaymentDate(rs.getDate("PaymentDate"));
                payment.setAmount(rs.getDouble("Amount"));
                payment.setStatus(rs.getString("Status"));
                payments.add(payment);
            }
            System.out.println("✅ Retrieved " + payments.size() + " unpaid students in period");
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return payments;
    }
    
    // 9. GET TOTAL COLLECTION
    public double getTotalCollection(String startDate, String endDate) {
        String sql = "SELECT COALESCE(SUM(Amount), 0) as Total FROM FeePayments WHERE PaymentDate BETWEEN ? AND ? AND Status='Paid'";
        
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, startDate);
            pstmt.setString(2, endDate);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                double total = rs.getDouble("Total");
                System.out.println("✅ Total collection: ₹" + total);
                return total;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // 10. TEST CONNECTION
    public boolean testConnection() {
        try (Connection conn = getConnection()) {
            System.out.println("✅ Database connected successfully!");
            return true;
        } catch (SQLException e) {
            System.out.println("❌ Connection failed: " + e.getMessage());
            return false;
        }
    }
}
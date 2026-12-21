package com.cravecart.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import org.mindrot.jbcrypt.BCrypt;

import com.cravecart.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (fullName == null || email == null || phone == null ||
                password == null || confirmPassword == null ||
                !password.equals(confirmPassword)) {

            response.sendRedirect(
                request.getContextPath() + "/register.jsp?error=password"
            );
            return;
        }

        String hashedPassword = BCrypt.hashpw(
            password, BCrypt.gensalt()
        );

        String sql = "INSERT INTO users "
                + "(full_name, email, phone, password) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, hashedPassword);

            ps.executeUpdate();

            response.sendRedirect(
                request.getContextPath() + "/login.jsp?registered=success"
            );

        } catch (java.sql.SQLIntegrityConstraintViolationException e) {

            response.sendRedirect(
                request.getContextPath() + "/register.jsp?error=exists"
            );

        } catch (Exception e) {

            throw new ServletException(
                "Unable to register user", e
            );
        }
    }
}

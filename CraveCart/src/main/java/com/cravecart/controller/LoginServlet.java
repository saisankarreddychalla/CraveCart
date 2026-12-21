
package com.cravecart.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.mindrot.jbcrypt.BCrypt;

import com.cravecart.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        String sql = "SELECT user_id, full_name, email, password, role "
                   + "FROM users WHERE email = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            int userId = 0;
            String fullName = null;
            String userEmail = null;
            String storedPassword = null;
            String userRole = null;

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    userId = rs.getInt("user_id");
                    fullName = rs.getString("full_name");
                    userEmail = rs.getString("email");
                    storedPassword = rs.getString("password");
                    userRole = rs.getString("role");
                }
            }

            if (storedPassword != null &&
                    BCrypt.checkpw(password, storedPassword)) {

                HttpSession session = request.getSession();

                String oldSessionId = session.getId();

                request.changeSessionId();

                String newSessionId = session.getId();

                String updateCart =
                    "UPDATE cart SET session_id = ? WHERE session_id = ?";

                try (PreparedStatement cartPs =
                        con.prepareStatement(updateCart)) {

                    cartPs.setString(1, newSessionId);
                    cartPs.setString(2, oldSessionId);
                    cartPs.executeUpdate();
                }

                session.setAttribute("userId", userId);
                session.setAttribute("userName", fullName);
                session.setAttribute("userEmail", userEmail);
                session.setAttribute("userRole", userRole);

                response.sendRedirect(
                    request.getContextPath() + "/home");

            } else {

                response.sendRedirect(
                    request.getContextPath()
                    + "/login.jsp?error=invalid");
            }

        } catch (Exception e) {
            throw new ServletException("Unable to login user", e);
        }
    }
}

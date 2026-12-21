package com.cravecart.service;

import com.cravecart.dao.UserDAO;
import com.cravecart.dao.impl.UserDAOImpl;
import com.cravecart.model.User;

import org.mindrot.jbcrypt.BCrypt;

public class UserService {

    private UserDAO userDAO = new UserDAOImpl();

    // Customer Registration
    public boolean registerUser(User user) {

        // 1. Validate input
        if (user == null ||
            user.getFullName() == null ||
            user.getEmail() == null ||
            user.getPassword() == null) {

            return false;
        }

        if (user.getFullName().isBlank() ||
            user.getEmail().isBlank() ||
            user.getPassword().isBlank()) {

            return false;
        }

        // 2. Check duplicate email
        User existingUser =
                userDAO.getUserByEmail(user.getEmail());

        if (existingUser != null) {
            System.out.println("Email already registered!");
            return false;
        }

        // 3. Hash password
        String hashedPassword =
                BCrypt.hashpw(user.getPassword(),
                        BCrypt.gensalt());

        user.setPassword(hashedPassword);

        // 4. Save user
        return userDAO.addUser(user);
    }

    // Customer Login
    public User loginUser(String email, String password) {

        // 1. Validate input
        if (email == null || password == null ||
            email.isBlank() || password.isBlank()) {

            return null;
        }

        // 2. Find user
        User user = userDAO.getUserByEmail(email);

        if (user == null) {
            return null;
        }

        // 3. Verify password
        boolean validPassword =
                BCrypt.checkpw(password, user.getPassword());

        if (validPassword) {
            return user;
        }

        return null;
    }
}

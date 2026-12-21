package com.cravecart.dao;

import java.util.List;
import com.cravecart.model.User;

public interface UserDAO {

    // Register a new customer
    boolean addUser(User user);

    // Find customer using email
    User getUserByEmail(String email);

    // Retrieve all customers
    List<User> getAllUsers();

}

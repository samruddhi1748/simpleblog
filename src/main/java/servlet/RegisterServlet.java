package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.User;
import dao.UserDAO;

import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get form parameters
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = new User();
        user.setFullname(fullname);
        user.setEmail(email);
        user.setPassword(password); // For production: hash password

        UserDAO userDAO = new UserDAO();
        boolean success = userDAO.register(user);

        if(success) {
            // Registration success → redirect to login tab
            request.setAttribute("message", "Registration successful! Please login.");
            request.getRequestDispatcher("auth.jsp").forward(request, response);
        } else {
            // Registration failed (email exists etc.)
            request.setAttribute("error", "Registration failed. Email may already exist.");
            request.getRequestDispatcher("auth.jsp").forward(request, response);
        }
    }
}

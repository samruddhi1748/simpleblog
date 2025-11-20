package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import dao.UserDAO;
import model.User;

import java.io.IOException;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Get current logged-in user from session
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        if(currentUser == null){
            // Not logged in
            response.sendRedirect("auth.jsp?error=Please login first");
            return;
        }

        // Get form parameters
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Update currentUser object
        currentUser.setFullname(fullname);
        currentUser.setEmail(email);
        currentUser.setPassword(password); // ideally hash password

        // Update in database
        UserDAO userDAO = new UserDAO();
        boolean updated = userDAO.updateUser(currentUser);

        if(updated){
            // Update session user
            session.setAttribute("currentUser", currentUser);
            response.sendRedirect("index.jsp?msg=Profile updated successfully");
        } else {
            response.sendRedirect("index.jsp?error=Unable to update profile");
        }
    }
}

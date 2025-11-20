package servlet;
import java.io.IOException;
import java.util.List;

import dao.PostDAO;
import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Post;
import model.User;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get form parameters
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Check credentials
        UserDAO userDAO = new UserDAO();
        User user = userDAO.login(email, password);

        if (user != null) {
            // Login success → store user in session
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            // Fetch posts for dashboard
            PostDAO postDAO = new PostDAO();
            List<Post> posts = postDAO.getDashboardPosts(); // optional method: e.g., recent posts
            request.setAttribute("posts", posts);

            // Fetch all posts for "View All Posts"
            List<Post> allPosts = postDAO.getAllPosts();
            request.setAttribute("allPosts", allPosts);

            // Forward to index.jsp
            request.getRequestDispatcher("index.jsp").forward(request, response);

        } else {
            // Login failed → redirect back with error
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("auth.jsp").forward(request, response);
        }
    }
}

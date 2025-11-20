package controller;

import dao.PostDAO;
import model.Post;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ListPostsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
        throws ServletException, IOException {
        
        PostDAO dao = new PostDAO();
        List<Post> posts = dao.getAllPosts();

        req.setAttribute("posts", posts);
        req.getRequestDispatcher("index.jsp").forward(req, resp);
    }
}

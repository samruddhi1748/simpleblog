package controller;

import dao.PostDAO;
import model.Post;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AddPostServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {

        Post p = new Post();
        p.setTitle(req.getParameter("title"));
        p.setBody(req.getParameter("body"));
        p.setAuthor(req.getParameter("author"));

        new PostDAO().addPost(p);

        resp.sendRedirect("list");
    }
}

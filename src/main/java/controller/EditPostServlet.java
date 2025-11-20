package controller;

import dao.PostDAO;
import model.Post;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class EditPostServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {
        
        int id = Integer.parseInt(req.getParameter("id"));
        Post post = new PostDAO().getPostById(id);

        req.setAttribute("post", post);
        req.getRequestDispatcher("edit-post.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {

        Post p = new Post();
        p.setId(Integer.parseInt(req.getParameter("id")));
        p.setTitle(req.getParameter("title"));
        p.setBody(req.getParameter("body"));
        p.setAuthor(req.getParameter("author"));

        new PostDAO().updatePost(p);
        resp.sendRedirect("list");
    }
}

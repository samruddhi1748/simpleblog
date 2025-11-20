package controller;

import dao.PostDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class DeletePostServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
        throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        new PostDAO().deletePost(id);

        resp.sendRedirect("list");
    }
}

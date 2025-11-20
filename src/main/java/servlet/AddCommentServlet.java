package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/add-comment")
public class AddCommentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // DB connection info
    private String jdbcURL = "jdbc:postgresql://localhost:5432/blogdb";
    private String jdbcUsername = "postgres";
    private String jdbcPassword = "System";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int postId = Integer.parseInt(request.getParameter("postId"));
        String author = request.getParameter("author");
        String comment = request.getParameter("comment");

        try {
            Class.forName("org.postgresql.Driver");
            Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

            String sql = "INSERT INTO comments(post_id, author, comment) VALUES(?,?,?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, postId);
            stmt.setString(2, author);
            stmt.setString(3, comment);
            stmt.executeUpdate();

            stmt.close();
            conn.close();

            // Redirect back to main page
            response.sendRedirect("list");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}

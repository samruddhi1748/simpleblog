package dao;

import model.Comment;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CommentDAO {

    private Connection conn;

    public CommentDAO() {
        try {
            Class.forName("org.postgresql.Driver");
            conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/blogdb", "postgres", "System"
            );
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Get all comments for a specific post
    public List<Comment> getCommentsByPostId(int postId) {
        List<Comment> list = new ArrayList<>();
        String sql = "SELECT * FROM comments WHERE post_id=? ORDER BY id ASC";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, postId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Comment c = new Comment();
                    c.setId(rs.getInt("id"));
                    c.setPostId(rs.getInt("post_id"));
                    c.setAuthor(rs.getString("author"));
                    c.setComment(rs.getString("comment"));
                    c.setCreatedAt(rs.getTimestamp("created_at"));

                    int parent = rs.getInt("parent_id");
                    if (rs.wasNull()) {
                        c.setParentId(null);
                    } else {
                        c.setParentId(parent);
                    }

                    list.add(c);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    // Add a new comment or reply
    public boolean addComment(Comment c) {
        String sql = "INSERT INTO comments(post_id, author, comment, parent_id, created_at) " +
                     "VALUES (?, ?, ?, ?, ?)";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, c.getPostId());
            ps.setString(2, c.getAuthor());
            ps.setString(3, c.getComment());

            if (c.getParentId() == null) {
                ps.setNull(4, Types.INTEGER);
            } else {
                ps.setInt(4, c.getParentId());
            }

            ps.setTimestamp(5, new Timestamp(System.currentTimeMillis()));
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get total number of comments
    public int getTotalComments() {
        String sql = "SELECT COUNT(*) FROM comments";
        try (Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Close connection when DAO is no longer needed
    public void close() {
        try {
            if (conn != null && !conn.isClosed()) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

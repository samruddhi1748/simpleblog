package model;

import java.sql.Timestamp;

public class Comment {
    private int id;
    private int postId;
    private String author;
    private String comment;
    private Timestamp createdAt;
    private Integer parentId; // null if top-level comment

    // Constructors
    public Comment() {}

    public Comment(int id, int postId, String author, String comment, Timestamp createdAt, Integer parentId) {
        this.id = id;
        this.postId = postId;
        this.author = author;
        this.comment = comment;
        this.createdAt = createdAt;
        this.parentId = parentId;
    }

    public Comment(int postId, String author, String comment, Integer parentId) {
        this.postId = postId;
        this.author = author;
        this.comment = comment;
        this.parentId = parentId;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getPostId() { return postId; }
    public void setPostId(int postId) { this.postId = postId; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public String getComment() { return comment; }
    public void setComment(String comment) { this.comment = comment; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Integer getParentId() { return parentId; }
    public void setParentId(Integer parentId) { this.parentId = parentId; }
}

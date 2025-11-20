<%@ page import="model.Post" %>
<%
    Post p = (Post) request.getAttribute("post");
%>

<h2>Edit Post</h2>

<form method="post" action="edit">
    <input type="hidden" name="id" value="<%= p.getId() %>"/>

    Title: <input type="text" name="title" value="<%= p.getTitle() %>"/><br/>
    Author: <input type="text" name="author" value="<%= p.getAuthor() %>"/><br/>
    Body:<br/>
    <textarea name="body" rows="5"><%= p.getBody() %></textarea><br/>

    <button type="submit">Update</button>
</form>

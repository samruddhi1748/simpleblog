<%@ page import="java.util.*, model.Post, model.Comment, dao.CommentDAO" %>
<%@ page import="model.User" %>
<%
    // Fetch posts from request (dashboard posts)
    List<Post> posts = (List<Post>) request.getAttribute("posts");
    if(posts == null) posts = new ArrayList<>();
    int totalPosts = posts.size();

    // Authors count
    Map<String, Integer> authorCounts = new HashMap<>();
    for(Post p : posts){
        authorCounts.put(p.getAuthor(), authorCounts.getOrDefault(p.getAuthor(),0)+1);
    }

    // Month counts placeholder
    Map<String,Integer> monthCounts = new LinkedHashMap<>();
    String[] months = {"Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"};
    for(String m : months) monthCounts.put(m,0);

    // Total comments
    CommentDAO commentDAO = new CommentDAO();
    int totalComments = commentDAO.getTotalComments();

    // Fetch all posts for "View All Posts"
    List<Post> allPosts = (List<Post>) request.getAttribute("allPosts");
    if(allPosts == null) allPosts = new ArrayList<>();
%>
<%@ page import="model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("auth.jsp"); // redirect to login if session expired
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Pastel Blog Admin Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;600&display=swap" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
/* ---------- RESET & BODY ---------- */
*{margin:0; padding:0; box-sizing:border-box;}
body{
    font-family:'Quicksand', sans-serif;

    /* ✨ Professional Pastel Gradient + Blur Photo Overlay */
    background:
        linear-gradient(135deg, rgba(255,240,245,0.9), rgba(255,230,240,0.9)),
        url('https://images.unsplash.com/photo-1524253482453-3fed8d2fe12b?auto=format&fit=crop&w=1600&q=80');

    background-size: cover;
    background-position: center;
    backdrop-filter: blur(4px);

    color:#333;
    display:flex;
    min-height:100vh;
    transition: all 0.3s;
}

/* DARK MODE — keeps it clean */
body.dark{
    background:
        linear-gradient(135deg, rgba(44,44,52,0.85), rgba(20,20,28,0.85)),
        url('https://images.unsplash.com/photo-1524253482453-3fed8d2fe12b?auto=format&fit=crop&w=1600&q=80');
    background-size: cover;
    background-position: center;
    color:#fff;
}


/* ---------- SIDEBAR ---------- */
.sidebar{width:250px;background:#ffeef2;display:flex;flex-direction:column;padding:30px 20px;transition:all 0.3s;position:fixed;height:100%;box-shadow:2px 0 15px rgba(0,0,0,0.1);}
.sidebar.dark{background:#444;color:#fff;}
.sidebar.collapsed{width:70px;padding:30px 10px;}
.sidebar h1{font-size:24px;color:#ff6f91;margin-bottom:40px;text-align:center;}
.sidebar a{text-decoration:none;color:#555;padding:12px 15px;margin-bottom:10px;border-radius:12px;transition:all 0.3s;display:flex;align-items:center;font-weight:600;}
.sidebar a:hover, .sidebar a.active{background:#ffcad4;color:#fff; transform:translateX(5px);}
.sidebar .toggle-btn{margin-top:auto;cursor:pointer;color:#ff6f91;text-align:center;}

/* ---------- MAIN CONTENT ---------- */
.main-content{margin-left:270px;padding:40px;flex:1;transition:all 0.3s;}
.sidebar.collapsed ~ .main-content{margin-left:90px;}
.main-content h2{color:#ff6f91;font-size:32px;margin-bottom:20px;}

/* ---------- DASHBOARD COUNTERS ---------- */
.counters{display:flex;gap:20px;margin-bottom:30px;flex-wrap:wrap;}
.counter{background:#fff0f5;border-radius:20px;padding:20px 30px;flex:1;text-align:center;box-shadow:0 8px 15px rgba(0,0,0,0.1);transition:all 0.3s;}
.counter:hover{transform:translateY(-5px);box-shadow:0 12px 20px rgba(0,0,0,0.15);}
.counter h3{font-size:24px;color:#ff6f91;}
.counter p{font-size:16px;color:#555;}

/* ---------- CREATE BUTTON ---------- */
.create-btn{display:inline-block;padding:12px 25px;background:#ffcad4;color:#fff;font-weight:bold;text-decoration:none;border-radius:50px;margin-bottom:30px;transition:all 0.3s; cursor:pointer;}
.create-btn:hover{background:#ff6f91;transform:scale(1.05) rotate(-1deg);box-shadow:0 5px 15px rgba(0,0,0,0.2);}

/* ---------- POST CARDS ---------- */
.post-card{background:#fff0f5;border-radius:20px;padding:20px 25px;margin-bottom:25px;box-shadow:0 8px 20px rgba(0,0,0,0.1);transition:all 0.4s;overflow:hidden;position:relative;}
.post-card.dark{background:#555;color:#fff;}
.post-card:hover{transform:translateY(-5px) scale(1.02);box-shadow:0 12px 25px rgba(0,0,0,0.15);}
.post-card h3{margin:0;color:#ff6f91;}
.post-card p{margin:10px 0;line-height:1.5;color:#555;}
.post-card small{color:#ff6f91;font-weight:600;}
.post-card a{margin-right:10px;color:#fff;text-decoration:none;background:#ff9aa2;padding:6px 12px;border-radius:50px;font-size:14px;transition:all 0.3s;}
.post-card a:hover{background:#ff6f91;transform:scale(1.1);}

/* ---------- COMMENTS FORM ---------- */
.comment-form{display:flex;flex-direction:column;margin-top:10px;}
.comment-form input,.comment-form textarea{padding:8px;margin-bottom:8px;border-radius:10px;border:1px solid #ffcad4;}
.comment-form button{padding:8px 12px;background:#ff6f91;color:#fff;border:none;border-radius:50px;cursor:pointer;transition:all 0.3s;}
.comment-form button:hover{background:#ff9aa2;transform:scale(1.05);}

/* ---------- PROFILE & SETTINGS ---------- */
.section{display:none;}
.section.active{display:block;}
.section h3{color:#ff6f91;margin-bottom:15px;}
.section input,.section button,.section select{padding:8px;margin-bottom:10px;border-radius:10px;border:1px solid #ffcad4;}
.section button{background:#ff6f91;color:#fff;border:none;cursor:pointer;transition:all 0.3s;}
.section button:hover{background:#ff9aa2;transform:scale(1.05);}

/* ---------- CHARTS ---------- */
.chart-container{background:#fff0f5;border-radius:20px;padding:20px;margin-bottom:30px;box-shadow:0 8px 20px rgba(0,0,0,0.1);}
.chart-container.dark{background:#555;}

/* ---------- MODAL ---------- */
.modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; overflow: auto; background-color: rgba(0,0,0,0.5);}
.modal-content { background-color: #fff0f5; margin: 10% auto; padding: 30px; border-radius: 20px; width: 400px; box-shadow: 0 8px 25px rgba(0,0,0,0.2); position: relative;}
.modal-content h2 { color: #ff6f91; margin-bottom: 20px;}
.modal-content input, .modal-content textarea, .modal-content button { width: 100%; padding: 10px; margin-bottom: 15px; border-radius: 10px; border: 1px solid #ffcad4;}
.modal-content button { background: #ff6f91; color: #fff; border: none; cursor: pointer; transition: all 0.3s;}
.modal-content button:hover { background: #ff9aa2;}
.close { position: absolute; top: 15px; right: 20px; font-size: 24px; font-weight: bold; color: #ff6f91; cursor: pointer;}

/* ---------- RESPONSIVE ---------- */
@media(max-width:768px){.sidebar{position:relative;width:100%;height:auto;flex-direction:row;overflow-x:auto;}.main-content{margin-left:0;padding:20px;}.counters{flex-direction:column;gap:15px;}}
</style>
</head>
<body>

<div class="sidebar" id="sidebar">
    <h1>My Blog 💖</h1>
    <a href="#" onclick="showSection(event,'dashboard')" class="active">Dashboard</a>
    <a href="#" onclick="showSection(event,'profile')">Profile</a>
    <a href="#" onclick="showSection(event,'settings')">Settings</a>
    <a href="#" onclick="showSection(event,'allPostsSection')">All Posts 📄</a>
    <div class="toggle-btn" onclick="toggleSidebar()">☰</div>
</div>

<div class="main-content">

<!-- ---------- DASHBOARD ---------- -->
<div id="dashboard" class="section active">
    <h2>Dashboard</h2>
    <div class="counters">
        <div class="counter"><h3><%= totalPosts %></h3><p>Total Posts</p></div>
        <div class="counter"><h3><%= authorCounts.size() %></h3><p>Authors</p></div>
        <div class="counter"><h3><%= totalComments %></h3><p>Comments</p></div>
    </div>
    <!-- CREATE BUTTONS -->
<a class="create-btn" onclick="showSection(event,'allPostsSection')">View All Posts 📄</a>
<a class="create-btn" id="createPostBtn">+ Create New Post</a>

<!-- Modal for creating post -->
<div id="createPostModal" class="modal">
    <div class="modal-content">
        <span class="close" onclick="closeModal()">&times;</span>
        <h2>Create New Post</h2>
        <form method="post" action="add">
            <label>Title:</label><br/>
            <input type="text" name="title" required/><br/>
            <label>Author:</label><br/>
            <input type="text" name="author" required/><br/>
            <label>Body:</label><br/>
            <textarea name="body" rows="5" required></textarea><br/>
            <button type="submit">Publish</button>
        </form>
    </div>
</div>
    
    <!-- Charts -->
    <div class="chart-container">
        <h3>Posts Per Author</h3>
        <canvas id="authorChart"></canvas>
    </div>
    <div class="chart-container">
        <h3>Posts Over Months</h3>
        <canvas id="monthChart"></canvas>
    </div>

    <!-- ---------- POSTS ---------- -->
    <% for(Post p : posts){ %>
        <div class="post-card">
            <h3><%= p.getTitle() %></h3>
            <p><%= p.getBody() %></p>
            <small>Author: <%= p.getAuthor() %></small><br><br>
            <a href="edit?id=<%= p.getId() %>">Edit ✏️</a>
            <a href="delete?id=<%= p.getId() %>">Delete 🗑️</a>

            <%-- Comments for this post --%>
            <%
                List<Comment> comments = commentDAO.getCommentsByPostId(p.getId());
            %>
            <div class="comments-section">
                <h4>Comments (<%= comments.size() %>)</h4>
                <% for(Comment c : comments){ %>
                    <div style="margin-bottom:5px;padding:5px 10px;border-radius:10px;background:#ffdce6;">
                        <strong><%= c.getAuthor() %>:</strong> <%= c.getComment() %>
                    </div>
                <% } %>
            </div>

            <%-- Comment Form --%>
            <form class="comment-form" action="add-comment" method="post">
                <input type="hidden" name="postId" value="<%= p.getId() %>">
                <input type="text" name="author" placeholder="Your Name" required>
                <textarea name="comment" placeholder="Write a comment..." required></textarea>
                <button type="submit">Add Comment 💌</button>
            </form>
        </div>
    <% } %>
</div>

<!-- ---------- ALL POSTS SECTION ---------- -->
<div id="allPostsSection" class="section">
    <h2>All Posts</h2>
    <% for(Post p : allPosts){ %>
        <div class="post-card">
            <h3><%= p.getTitle() %></h3>
            <p><%= p.getBody() %></p>
            <small>Author: <%= p.getAuthor() %></small><br><br>

            <%-- Comments for this post --%>
            <%
                List<Comment> comments = commentDAO.getCommentsByPostId(p.getId());
            %>
            <div class="comments-section">
                <h4>Comments (<%= comments.size() %>)</h4>
                <% for(Comment c : comments){ %>
                    <div style="margin-bottom:5px;padding:5px 10px;border-radius:10px;background:#ffdce6;">
                        <strong><%= c.getAuthor() %>:</strong> <%= c.getComment() %>
                    </div>
                <% } %>
            </div>

            <%-- Comment Form --%>
            <form class="comment-form" action="add-comment" method="post">
                <input type="hidden" name="postId" value="<%= p.getId() %>">
                <input type="text" name="author" placeholder="Your Name" required>
                <textarea name="comment" placeholder="Write a comment..." required></textarea>
                <button type="submit">Add Comment 💌</button>
            </form>
        </div>
    <% } %>
</div>

<!-- ---------- PROFILE ---------- -->
<div id="profile" class="section">
    <h2>Profile</h2>
    <h3>Update Your Info</h3>
    <form method="post" action="UpdateProfileServlet">
        <input type="hidden" name="id" value="<%= currentUser.getId() %>">
        <input type="text" name="fullname" placeholder="Full Name" value="<%= currentUser.getFullname() %>" required><br>
        <input type="email" name="email" placeholder="Email" value="<%= currentUser.getEmail() %>" required><br>
        <input type="password" name="password" placeholder="Password" value="<%= currentUser.getPassword() %>" required><br>
        <button type="submit">Update Profile 💖</button>
    </form>
</div>


<!-- ---------- SETTINGS ---------- -->
<div id="settings" class="section">
    <h2>Settings</h2>
    <h3>Customize Dashboard</h3>
    <form>
        <label>Theme:</label><br>
        <select id="themeSelect">
            <option value="pastel">Pastel</option>
            <option value="dark">Dark</option>
        </select><br><br>
        <button type="button" onclick="applyTheme()">Save Settings ⚙️</button>
    </form>
</div>

</div>

<script>
// Sidebar Toggle
function toggleSidebar(){ document.getElementById('sidebar').classList.toggle('collapsed'); }

// Section Navigation
function showSection(e,id){
    e.preventDefault();
    document.querySelectorAll('.section').forEach(s=>s.classList.remove('active'));
    document.querySelectorAll('.sidebar a').forEach(a=>a.classList.remove('active'));
    document.getElementById(id).classList.add('active');
    e.currentTarget.classList.add('active');
}

// Theme Toggle
function applyTheme(){
    let val = document.getElementById('themeSelect').value;
    if(val==='dark'){
        document.body.classList.add('dark');
        document.querySelectorAll('.sidebar').forEach(s=>s.classList.add('dark'));
        document.querySelectorAll('.post-card').forEach(p=>p.classList.add('dark'));
        document.querySelectorAll('.chart-container').forEach(c=>c.classList.add('dark'));
    }else{
        document.body.classList.remove('dark');
        document.querySelectorAll('.sidebar').forEach(s=>s.classList.remove('dark'));
        document.querySelectorAll('.post-card').forEach(p=>p.classList.remove('dark'));
        document.querySelectorAll('.chart-container').forEach(c=>c.classList.remove('dark'));
    }
}

// ---------- Modal ----------
// ---------- Modal ----------
document.getElementById('createPostBtn').addEventListener('click', function(e){
    e.preventDefault();
    document.getElementById('createPostModal').style.display = 'block';
});
function closeModal(){ 
    document.getElementById('createPostModal').style.display = 'none'; 
}
window.onclick = function(event) {
    const modal = document.getElementById('createPostModal');
    if (event.target == modal) { modal.style.display = "none"; }
}

// ---------- Chart.js ----------
// Posts per Author
const authorCtx = document.getElementById('authorChart').getContext('2d');
const authorChart = new Chart(authorCtx,{
    type:'bar',
    data:{
        labels:[<% for(String a : authorCounts.keySet()){ %>'<%= a %>',<% } %>],
        datasets:[{ label:'Posts', data:[<% for(Integer c : authorCounts.values()){ %><%= c %>,<% } %>], backgroundColor:'#ff9aa2', borderRadius:10 }]
    },
    options:{ responsive:true, plugins:{ legend:{ display:false } }, scales:{ y:{ beginAtZero:true } } }
});
// Posts over Months
const monthCtx = document.getElementById('monthChart').getContext('2d');
const monthChart = new Chart(monthCtx,{
    type:'line',
    data:{
        labels:[<% for(String m : monthCounts.keySet()){ %>'<%= m %>',<% } %>],
        datasets:[{ label:'Posts', data:[<% for(Integer c : monthCounts.values()){ %><%= c %>,<% } %>], borderColor:'#ff6f91', backgroundColor:'rgba(255,111,145,0.2)', tension:0.4, fill:true, pointBackgroundColor:'#ff6f91', pointRadius:6 }]
    },
    options:{ responsive:true, plugins:{ legend:{ display:false } }, scales:{ y:{ beginAtZero:true } } }
});
</script>
</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Login/Register</title>
    <style>
        
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}


body {
  margin: 0;
  height: 100vh;
  overflow: hidden;
  font-family: 'Quicksand', sans-serif;
  color: #222;


  background: linear-gradient(135deg, #ffdde7, #e8d4ff, #ffd9f4, #ffe6ff);
  background-size: 500% 500%;
  animation: pastelShift 16s ease infinite;

  position: relative;
}

@keyframes pastelShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}


body::before {
  content: "";
  position: fixed;
  inset: 0;
  background: url('https://i.ibb.co/pX5tQ2N/pastel-floral.png');
  opacity: 0.25;
  background-size: cover;
  background-position: center;
  pointer-events: none;
  mix-blend-mode: soft-light;
  animation: floralFloat 18s linear infinite alternate;
}

@keyframes floralFloat {
  0% { transform: scale(1) translateY(0px); }
  100% { transform: scale(1.05) translateY(-15px); }
}


#stars, #stars2, #stars3 {
  position: fixed;
  width: 100%;
  height: 100%;
  top: 0;
  left: 0;
  pointer-events: none;
  z-index: 1;
}


.star {
  position: absolute;
  background: #b48bff; 
  border-radius: 50%;
  opacity: 0.85;
  animation: blink 2.3s infinite ease-in-out;
  box-shadow: 0 0 6px rgba(180, 130, 255, 0.8);
}


#stars .star {
  width: 1.5px;
  height: 1.5px;
  background: #c59aff; /* pastel purple */
  box-shadow: 0 0 6px rgba(190, 150, 255, 0.8);
}

#stars2 .star {
  width: 2.3px;
  height: 2.3px;
  background: #ff9ad3; /* pastel pink */
  box-shadow: 0 0 8px rgba(255, 160, 220, 0.9);
}

#stars3 .star {
  width: 3.2px;
  height: 3.2px;
  background: #8cc9ff; /* pastel blue */
  opacity: 0.9;
  box-shadow: 0 0 10px rgba(150, 200, 255, 1);
}


@keyframes blink {
  0% { opacity: 0.5; transform: scale(0.95); }
  50% { opacity: 0.95; transform: scale(1.15); }
  100% { opacity: 0.5; transform: scale(0.95); }
}


#stars .star { width: 1px; height: 1px; animation-duration: 1.5s; }
#stars2 .star { width: 2px; height: 2px; animation-duration: 2.5s; }
#stars3 .star { width: 3px; height: 3px; animation-duration: 3.5s; opacity: 0.4; }

@keyframes blink {
  0%, 100% { opacity: 0.8; }
  50% { opacity: 0.2; }
}


.container {
    width: 400px;
    margin: 100px auto;
    position: relative;
    overflow: hidden;

    background: rgba(255, 255, 255, 0.45);
    backdrop-filter: blur(20px);

    border-radius: 20px;
    border: 2px solid rgba(255,255,255,0.5);
    box-shadow: 0 0 25px rgba(255, 150, 205, 0.55),
                0 0 40px rgba(180, 130, 255, 0.45);

    animation: softFloat 4s ease-in-out infinite alternate;
    z-index: 10;
}

@keyframes softFloat {
  0% { transform: translateY(0); }
  100% { transform: translateY(-8px); }
}


#form-slider {
    display: flex;
    width: 800px;
    transition: transform 0.5s ease-in-out;
}


form {
    width: 400px;
    padding: 30px;
    box-sizing: border-box;
}

h2 {
    font-size: 28px;
    text-align: center;
    margin-bottom: 15px;
    color: #3a2a6a;
    text-shadow: 0 0 3px rgba(255,255,255,0.7);
}


input {
    width: 100%;
    margin: 14px 0;
    padding: 12px 14px;
    border-radius: 10px;
    border: 1px solid rgba(0,0,0,0.25);
    outline: none;

    background: rgba(255,255,255,0.8);
    color: #222; /* Visible text */
    font-size: 15px;

    transition: 0.3s ease;
}


input::placeholder {
    color: #444;
    opacity: 0.8;
}


input:focus {
    background: rgba(255,255,255,1);
    box-shadow: 0 0 12px rgba(255,135,195,0.7);
    border-color: #ff78c6;
    transform: scale(1.02);
}


button {
    width: 100%;
    padding: 12px;

    background: linear-gradient(135deg, #ffb3d9, #c5a6ff);
    border: none;
    border-radius: 10px;

    cursor: pointer;
    font-weight: bold;
    color: #222;
    font-size: 16px;

    box-shadow: 0 0 12px rgba(255, 80, 160, 0.4);
    transition: 0.3s ease;
    position: relative;
    overflow: hidden;
}

/* Button hover glow */
button:hover {
    transform: scale(1.05);
    box-shadow: 0 0 18px rgba(255, 100, 180, 0.8);
}

/* Ripple effect */
button::after {
    content: "";
    position: absolute;
    width: 0;
    height: 0;
    background: rgba(255,255,255,0.6);
    border-radius: 50%;
    left: 50%;
    top: 50%;
    transform: translate(-50%,-50%);
    transition: 0.4s;
}

button:hover::after {
    width: 250px;
    height: 250px;
}


.toggle-link {
    text-align: center;
    margin-top: 12px;
    cursor: pointer;
    color: #4a2e86;
    font-weight: bold;
    text-shadow: 0 0 4px rgba(255,255,255,0.8);
    transition: 0.3s;
}

.toggle-link:hover {
    color: #000;
    transform: scale(1.08);
}


.error-msg {
    color: #c6004b;
    font-weight: bold;
    text-align: center;
    margin-top: 10px;
}

#butterflies {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    pointer-events: none; 
    overflow: hidden;
    z-index: 2; 
}

.butterfly {
    position: absolute;
    width: 30px;
    height: 30px;
    background-size: contain;
    background-repeat: no-repeat;
    opacity: 0.9;
    animation: flutter 3s infinite ease-in-out, floatUp 12s linear infinite;
}


@keyframes floatUp {
    0% {
        transform: translateY(100vh) translateX(0);
        opacity: 0;
    }
    10% { opacity: 0.9; }
    100% {
        transform: translateY(-20vh) translateX(40px);
        opacity: 0;
    }
}


@keyframes flutter {
    0%, 100% { transform: rotate(-8deg) scale(1); }
    50% { transform: rotate(8deg) scale(1.1); }
}

 
    </style>
</head>
<body>
<div id="stars"></div>
<div id="stars2"></div>
<div id="stars3"></div>
  <div id="butterflies"></div>


<%
    String error = (String) request.getAttribute("error");
%>

<div class="container">
    <div id="form-slider">

        <!-- LOGIN FORM -->
        <form method="post" action="LoginServlet">
            <h2>Login</h2>
            <input type="hidden" name="action" value="login" />
            <input type="text" name="email" placeholder="Email" required />
            <input type="password" name="password" placeholder="Password" required />
            <button type="submit">Login</button>

            <div class="toggle-link" onclick="toggleForm()">Don't have an account? Register</div>

            <div class="error-msg">
                <% if (error != null && error.contains("login")) { out.print(error); } %>
            </div>
        </form>

        <!-- REGISTER FORM -->
        <form method="post" action="RegisterServlet">
            <h2>Register</h2>
            <input type="hidden" name="action" value="register" />
            <input type="text" name="username" placeholder="Username" required />
            <input type="email" name="email" placeholder="Email" required />
            <input type="password" name="password" placeholder="Password" required />
            <button type="submit">Register</button>

            <div class="toggle-link" onclick="toggleForm()">Already have an account? Login</div>

            <div class="error-msg">
                <% if (error != null && error.contains("register")) { out.print(error); } %>
            </div>
        </form>

    </div>
</div>

<script>
    let slider = document.getElementById('form-slider');
    let showingRegister = false;

    function toggleForm() {
        if (showingRegister) {
            slider.style.transform = 'translateX(0)';
        } else {
            slider.style.transform = 'translateX(-400px)';
        }
        showingRegister = !showingRegister;
    }
</script>
<script>
  const starContainers = [
    document.getElementById('stars'),
    document.getElementById('stars2'),
    document.getElementById('stars3')
  ];

  const starCounts = [100, 70, 50]; 
  const maxSpeed = 0.15; 

 
  starContainers.forEach((container, i) => {
    for (let j = 0; j < starCounts[i]; j++) {
      const star = document.createElement('div');
      star.classList.add('star');
      container.appendChild(star);

     
      star.style.top = Math.random() * 100 + 'vh';
      star.style.left = Math.random() * 100 + 'vw';

     
      star.dataset.speedX = (Math.random() * maxSpeed * 2 - maxSpeed).toFixed(3);
      star.dataset.speedY = (Math.random() * maxSpeed * 2 - maxSpeed).toFixed(3);
    }
  });

 
  function animateStars() {
    starContainers.forEach(container => {
      container.querySelectorAll('.star').forEach(star => {
       
        let top = parseFloat(star.style.top);
        let left = parseFloat(star.style.left);

       
        top += parseFloat(star.dataset.speedY);
        left += parseFloat(star.dataset.speedX);

      
        if (top > 100) top = 0;
        else if (top < 0) top = 100;

        if (left > 100) left = 0;
        else if (left < 0) left = 100;

       
        star.style.top = top + 'vh';
        star.style.left = left + 'vw';
      });
    });

    requestAnimationFrame(animateStars);
  }

  animateStars();
</script>
<script>
const butterflyColors = [
    "https://i.imgur.com/RC7Zx4f.png",
    "https://i.imgur.com/XvFsj0L.png", 
    "https://i.imgur.com/1lAoTz4.png", 
    "https://i.imgur.com/xgLzrtA.png" 
];

function createButterfly() {
    const butterfly = document.createElement("div");
    butterfly.classList.add("butterfly");

   
    butterfly.style.backgroundImage = `url(${butterflyColors[Math.floor(Math.random() * butterflyColors.length)]})`;

    butterfly.style.left = Math.random() * 100 + "vw";
    butterfly.style.animationDuration = 10 + Math.random() * 8 + "s";

    document.getElementById("butterflies").appendChild(butterfly);

    
    setTimeout(() => {
        butterfly.remove();
    }, 15000);
}


setInterval(createButterfly, 2000); 


for (let i = 0; i < 5; i++) createButterfly();
</script>




</body>
</html>

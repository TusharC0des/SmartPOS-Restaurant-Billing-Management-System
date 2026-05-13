document.getElementById("loginForm").addEventListener("submit", function(e) {

    e.preventDefault();

    let username = document.getElementById("username").value.trim();
    let password = document.getElementById("password").value.trim();

    if(username === "admin" && password === "1234") {
        alert("Login Successful!");
        window.location.href = "index.jsp";
    } else {
        alert("Invalid Username or Password");
    }

});

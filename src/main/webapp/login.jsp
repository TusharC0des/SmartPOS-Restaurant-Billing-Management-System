<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mahalaxmi POS Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="<%=path%>/css/login.css">
</head>

<body>

<div class="container-fluid p-0">
    <div class="row g-0">

        <!-- LEFT SIDE - BRANDING -->
        <div class="col-md-6 left-side" style="background-image: url('<%= request.getContextPath() %>/img/a.jpg');">
            <div class="left-content">
                <h2><span class="logo">
                        <i class="fa-solid fa-utensils"></i>
                    </span>
                </h2>
                <h1>Mahalaxmi<br>Sandwich Center</h1>
                <p>
                    Manage your menu, track sales, and organize
                    inventory all in one place.
                </p>
            </div>
        </div>

        <!-- RIGHT SIDE - LOGIN FORM -->
        <div class="col-md-6 right-side d-flex align-items-center justify-content-center">

            <div class="login-box">
                <h2 class="fw-bold">Welcome Back</h2>
                <p class="text-muted mb-4">Please enter your details to sign in.</p>

                <!-- DISPLAY SUCCESS/ERROR MESSAGES -->
                <%
                    String successMsg = request.getParameter("success");
                    String errorMsg = request.getParameter("error");
                %>

                <% if (successMsg != null) { %>
                <div class="alert alert-success alert-dismissible fade show">
                    <%= successMsg %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <% } %>

<%--                <% if (errorMsg != null) { %>--%>
<%--                <div class="alert alert-danger alert-dismissible fade show">--%>
<%--                    <%= errorMsg %>--%>
<%--                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>--%>
<%--                </div>--%>
<%--                <% } %>--%>

                <!-- LOGIN FORM -->
                <form id="loginForm" method="POST" action="<%=path%>/loginServlet">

                    <!-- USERNAME FIELD -->
                    <div class="mb-3">
                        <label class="fw-semibold">Username</label>
                        <div class="input-group">
                            <span class="input-group-text bg-white">
                                <i class="fa fa-user text-secondary"></i>
                            </span>
                            <input
                                    type="text"
                                    id="username"
                                    name="username"
                                    class="form-control"
                                    placeholder="Enter your username"
                                    required
                            >
                        </div>
                        <small class="text-danger d-none" id="usernameError"></small>
                    </div>

                    <!-- PASSWORD FIELD -->
                    <div class="mb-3">
                        <div class="d-flex justify-content-between">
                            <label class="fw-semibold">Password</label>
                            <a href="<%=path%>/forgotPassword.jsp" class="forgot text-decoration-none">
                                Forgot password?
                            </a>
                        </div>
                        <div class="input-group">
                            <span class="input-group-text bg-white">
                                <i class="fa fa-lock text-secondary"></i>
                            </span>
                            <input
                                    type="password"
                                    id="password"
                                    name="password"
                                    class="form-control"
                                    placeholder="Enter your password"
                                    required
                            >
                            <button
                                    type="button"
                                    class="btn btn-outline-secondary"
                                    onclick="togglePasswordVisibility()"
                                    id="togglePassword"
                            >
                                <i class="fa fa-eye"></i>
                            </button>
                        </div>
                        <small class="text-danger d-none" id="passwordError"></small>
                    </div>

                    <!-- REMEMBER ME CHECKBOX -->
                    <div class="mb-3 form-check">
                        <input
                                type="checkbox"
                                id="rememberMe"
                                name="rememberMe"
                                class="form-check-input"
                        >
                        <label class="form-check-label" for="rememberMe">
                            Remember me
                        </label>
                    </div>

                    <!-- SIGN IN BUTTON -->
                    <button type="submit" class="btn btn-custom w-100 mt-3">
                        <i class="fa fa-sign-in me-2"></i> Sign in
                    </button>

                    <p class="text-center mt-4 security-text">
                        <i class="fa fa-shield me-1"></i> Protected by Mahalaxmi Admin Security
                    </p>
                </form>
            </div>

        </div>

    </div>
</div>

<!-- SCRIPTS -->
<script>

    // Toggle password visibility
    function togglePasswordVisibility() {
        const passwordInput = document.getElementById('password');
        const toggleBtn = document.getElementById('togglePassword');

        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            toggleBtn.innerHTML = '<i class="fa fa-eye-slash"></i>';
        } else {
            passwordInput.type = 'password';
            toggleBtn.innerHTML = '<i class="fa fa-eye"></i>';
        }
    }

    // Form validation
    document.getElementById('loginForm').addEventListener('submit', function(e) {
        const username = document.getElementById('username').value.trim();
        const password = document.getElementById('password').value.trim();
        let isValid = true;

        // Reset error messages
        document.getElementById('usernameError').classList.add('d-none');
        document.getElementById('passwordError').classList.add('d-none');

        // Validate username
        if (!username) {
            document.getElementById('usernameError').textContent = 'Username is required';
            document.getElementById('usernameError').classList.remove('d-none');
            isValid = false;
        }

        // Validate password
        if (!password) {
            document.getElementById('passwordError').textContent = 'Password is required';
            document.getElementById('passwordError').classList.remove('d-none');
            isValid = false;
        } else if (password.length < 6) {
            document.getElementById('passwordError').textContent = 'Password must be at least 6 characters';
            document.getElementById('passwordError').classList.remove('d-none');
            isValid = false;
        }

        if (!isValid) {
            e.preventDefault();
        }
    });

</script>

</body>
</html>
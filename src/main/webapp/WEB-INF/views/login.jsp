<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
 pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Employee Login</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #6dd5fa, #2980b9);
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .login-container {
        background: #fff;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.2);
        width: 350px;
        text-align: center;
    }

    h1 {
        color: #2980b9;
        margin-bottom: 25px;
    }

    table {
        width: 100%;
        border-spacing: 12px;
    }

    td {
        text-align: left;
        font-weight: bold;
        color: #333;
    }

    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 8px 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
    }

    input[type="text"]:focus, input[type="password"]:focus {
        border-color: #2980b9;
        outline: none;
    }

    input[type="submit"] {
        margin-top: 20px;
        width: 100%;
        padding: 10px;
        background: #2980b9;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.3s;
    }

    input[type="submit"]:hover {
        background: #1a5276;
    }

    p {
        margin-top: 15px;
        font-size: 14px;
    }

    p a {
        color: #2980b9;
        text-decoration: none;
        font-weight: bold;
    }

    p a:hover {
        text-decoration: underline;
    }

    .error {
        color: red;
        font-weight: bold;
        margin-top: 10px;
    }
</style>
</head>
<body>
 <div class="login-container">
  <h1>Employee Login</h1>
  <form action="<%= request.getContextPath() %>/login" method="post">
   <table>
    <tr>
     <td>Username</td>
     <td><input type="text" name="username" required/></td>
    </tr>
    <tr>
     <td>Password</td>
     <td><input type="password" name="password" required/></td>
    </tr>
   </table>
   <input type="submit" value="Login" />
  </form>
  <p class="error">
      <%= request.getAttribute("errorMessage") != null ? request.getAttribute("errorMessage") : "" %>
  </p>
  <p>
      Don't have an account? <a href="<%= request.getContextPath() %>/register">Register</a>
  </p>
 </div>
</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<style>

body{
    font-family: Arial;
    background:#f2f2f2;
}

.container{
    width:350px;
    margin:100px auto;
    background:white;
    padding:30px;
    border-radius:10px;
}

input{
    width:100%;
    padding:10px;
    margin:10px 0;
}

button{
    width:100%;
    padding:10px;
    background:#007bff;
    color:white;
    border:none;
}

</style>

</head>

<body>

<div class="container">

<h2>Login</h2>


<form action="${pageContext.request.contextPath}/auth" method="post">

<input type="hidden" name="action" value="login">


Email:

<input type="email" name="email">


Password:

<input type="password" name="password">


<button type="submit">
Login
</button>


</form>


<br>

<a href="register.jsp">
Create Account
</a>


</div>

</body>

</html>
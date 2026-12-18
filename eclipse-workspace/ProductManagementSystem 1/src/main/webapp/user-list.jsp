<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.demo.model.User" %>

<html>
<head>
    <title>User List</title>

    <style>

        body{
            font-family: Arial;
            background:#f4f4f4;
            margin:20px;
        }

        table{
            width:100%;
            border-collapse:collapse;
            background:white;
        }

        th,td{
            border:1px solid #ddd;
            padding:10px;
            text-align:center;
        }

        th{
            background:#2196F3;
            color:white;
        }

        a{
            text-decoration:none;
            padding:6px 12px;
            background:#4CAF50;
            color:white;
            border-radius:4px;
        }

        a.delete{
            background:red;
        }

    </style>

</head>

<body>

<h2>User List</h2>

<a href="${pageContext.request.contextPath}/admin-dashboard.jsp" class="btn btn-success">
    Dashboard
</a>

<br><br>

<table>

<tr>

    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Role</th>
    <th>Action</th>

</tr>

<%

List<User> users=(List<User>)request.getAttribute("users");

if(users!=null){

for(User u:users){

%>

<tr>

<td><%=u.getId()%></td>

<td><%=u.getName()%></td>

<td><%=u.getEmail()%></td>

<td><%=u.getRole()%></td>

<td>
<a href="${pageContext.request.contextPath}/users?action=edit&id=${user.id}"
   class="btn btn-success btn-sm">
    Edit
</a>
<a class="delete"
href="UserServlet?action=delete&id=<%=u.getId()%>"
onclick="return confirm('Delete User?')">
Delete
</a>

</td>

</tr>

<%

}

}

%>

</table>

</body>
</html>
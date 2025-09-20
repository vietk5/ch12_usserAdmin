
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Admin</title>
        <link rel="stylesheet" href="styles/main.css" type="text/css"/>
    </head>
    <body>
        <h1>Users</h1>
        <table>
            <tr>
                <th><b>First Name</b></th>
                <th><b>Last Name</b></th>
                <th colspan="3"><b>Email</b></th>
            </tr>
            <%@ taglib prefix="c" uri="jakarta.tags.core" %>
            <c:forEach var="user" items="${users}">
            <tr>
                <td>${user.firstName}</td>
                <td>${user.lastName}</td>
                <td>${user.email}</td>
                <td> <a href="userAdmin?action=display_user&amp;email=${user.email}">Update</a></td>
                <td> <a href="userAdmin?action=delete_user&amp;email=${user.email}">Delete</a></td>
            </tr>
            </c:forEach>
            
        </table>
            <p><a href="userAdmin">Refresh</a></p>
    </body>
</html>

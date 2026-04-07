<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee List</title>
</head>
<body>

<h2>Danh sách nhân viên</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Tên</th>
        <th>Lương</th>
        <th>Đánh giá</th>
    </tr>

    <c:forEach var="e" items="${employeeList}">
        <tr>
            <td><c:out value="${e.id}"/></td>
            <td>${e.name}</td>
            <td>${e.salary}</td>

            <td>
                <c:choose>
                    <c:when test="${e.salary >= 10000}">
                        Mức lương cao
                    </c:when>
                    <c:otherwise>
                        Mức lương cơ bản
                    </c:otherwise>
                </c:choose>
            </td>

        </tr>
    </c:forEach>

</table>

</body>
</html>
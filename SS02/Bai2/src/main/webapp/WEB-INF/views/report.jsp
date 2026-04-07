<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${reportTitle}</title>
</head>
<body>
<%-- Trang bao cao da duoc refactor sang EL + JSTL, khong dung scriptlet. --%>
<h1>${reportTitle}</h1>

<table border="1">
    <tr>
        <th>STT</th>
        <th>Ho ten</th>
        <th>Diem</th>
        <th>Xep loai</th>
    </tr>
    <c:forEach var="student" items="${studentList}" varStatus="loop">
        <tr>
            <td>${loop.index + 1}</td>
            <td><c:out value="${student.fullName}" /></td>
            <td>${student.score}</td>
            <td>
                <c:choose>
                    <c:when test="${student.score >= 90}">Xuat sac</c:when>
                    <c:when test="${student.score >= 80}">Gioi</c:when>
                    <c:when test="${student.score >= 70}">Kha</c:when>
                    <c:when test="${student.score >= 60}">Trung binh kha</c:when>
                    <c:when test="${student.score >= 50}">Trung binh</c:when>
                    <c:otherwise>Yeu</c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>

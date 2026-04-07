<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<div>
    <p>Xin chào, <c:out value="${sessionScope.loggedUser}"/> | Vai trò: <c:out value="${sessionScope.role}"/></p>
    <a href="<c:url value='/employees'/>">Danh sách nhân viên</a> |
    <a href="<c:url value='/logout'/>">Đăng xuất</a>
</div>
<hr>

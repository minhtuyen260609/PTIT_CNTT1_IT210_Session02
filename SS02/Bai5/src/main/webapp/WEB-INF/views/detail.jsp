<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<html>
<head><title>Chi tiết nhân viên</title></head>
<body>
<h3>Chi tiết: <c:out value="${employee.fullName}"/></h3>
<ul>
    <li>Mã: ${employee.code}</li>
    <li>Lương:
        <c:choose>
            <c:when test="${sessionScope.role == 'hr_manager'}">
                <fmt:formatNumber value="${employee.salary}" type="currency" currencySymbol="VNĐ"/>
            </c:when>
            <c:otherwise>***</c:otherwise>
        </c:choose>
    </li>
</ul>
<a href="<c:url value='/employees'/>">Quay lại danh sách</a>
</body>
</html>

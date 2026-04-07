<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh s&#225;ch &#273;&#417;n h&#224;ng</title>
</head>
<body>
<c:set var="pageTitle" value="Danh s&#225;ch &#273;&#417;n h&#224;ng" scope="page" />
<fmt:setLocale value="vi_VN" />

<h1>${pageScope.pageTitle}</h1>
<p>Xin ch&#224;o, <c:out value="${sessionScope.loggedUser}" />! Vai tr&#242;: <c:out value="${sessionScope.role}" /></p>
<p><a href="${pageContext.request.contextPath}/logout">&#272;&#259;ng xu&#7845;t</a></p>

<table border="1">
    <tr>
        <th>M&#227; &#273;&#417;n</th>
        <th>T&#234;n s&#7843;n ph&#7849;m</th>
        <th>T&#7893;ng ti&#7873;n</th>
        <th>Ng&#224;y &#273;&#7863;t</th>
    </tr>
    <c:forEach var="order" items="${requestScope.orderList}">
        <tr>
            <td><c:out value="${order.orderCode}" /></td>
            <td><c:out value="${order.productName}" /></td>
            <td><fmt:formatNumber value="${order.totalAmount}" type="currency" currencyCode="VND" maxFractionDigits="0" /></td>
            <td><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy" /></td>
        </tr>
    </c:forEach>
</table>

<p>T&#7893;ng l&#432;&#7907;t xem &#273;&#417;n h&#224;ng to&#224;n h&#7879; th&#7889;ng: ${applicationScope.totalViewCount}</p>
</body>
</html>

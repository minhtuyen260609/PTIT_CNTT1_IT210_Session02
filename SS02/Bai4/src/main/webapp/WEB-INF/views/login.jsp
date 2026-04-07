<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>&#272;&#259;ng nh&#7853;p</title>
</head>
<body>
<c:set var="pageTitle" value="&#272;&#259;ng nh&#7853;p h&#7879; th&#7889;ng qu&#7843;n l&#253; &#273;&#417;n h&#224;ng" scope="page" />

<h1>${pageScope.pageTitle}</h1>

<c:if test="${not empty requestScope.errorMessage}">
    <p style="color: red;">
        <c:out value="${requestScope.errorMessage}" />
    </p>
</c:if>

<form action="${pageContext.request.contextPath}/login" method="post">
    <div>
        <label for="username">T&#234;n &#273;&#259;ng nh&#7853;p:</label>
        <input id="username" name="username" type="text">
    </div>
    <div>
        <label for="password">M&#7853;t kh&#7849;u:</label>
        <input id="password" name="password" type="password">
    </div>
    <button type="submit">&#272;&#259;ng nh&#7853;p</button>
</form>

<p>T&#224;i kho&#7843;n m&#7851;u: admin/admin123 ho&#7863;c staff/staff123</p>
</body>
</html>

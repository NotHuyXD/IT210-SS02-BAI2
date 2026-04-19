<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- Khai báo thư viện JSTL Core --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <%-- Đã thay thế HTML Comment bằng JSP Comment để ẩn khỏi phía Client --%>
    <title>Báo cáo điểm</title>
</head>
<body>

    <%-- Sử dụng EL để lấy dữ liệu từ Model --%>
    <h1>${reportTitle}</h1>

    <table border="1">
        <tr>
            <th>STT</th>
            <th>Họ tên</th>
            <th>Điểm</th>
            <th>Xếp loại</th>
        </tr>

        <%-- Sử dụng c:forEach thay cho vòng lặp for của Java --%>
        <c:forEach var="sv" items="${studentList}" varStatus="status">
            <tr>
                <%-- varStatus="status" cung cấp thuộc tính index bắt đầu từ 0 --%>
                <td>${status.index + 1}</td>

                <%-- Dùng c:out để tự động escape HTML, ngăn chặn lỗi bảo mật XSS --%>
                <td><c:out value="${sv.fullName}" /></td>

                <%-- Hiển thị điểm bằng EL, loại bỏ lỗi dư dấu chấm phẩy --%>
                <td>${sv.score}</td>

                <%-- Sử dụng c:choose thay thế cho khối lệnh if-else-if --%>
                <td>
                    <c:choose>
                        <c:when test="${sv.score >= 90}">Xuất sắc</c:when>
                        <c:when test="${sv.score >= 80}">Giỏi</c:when>
                        <c:when test="${sv.score >= 70}">Khá</c:when>
                        <c:when test="${sv.score >= 60}">Trung bình khá</c:when>
                        <c:when test="${sv.score >= 50}">Trung bình</c:when>
                        <c:otherwise>Yếu</c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>

</body>
</html>
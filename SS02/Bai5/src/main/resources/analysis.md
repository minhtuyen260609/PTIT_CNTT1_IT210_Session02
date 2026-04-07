# Báo cáo phân tích

## Câu 1: XSS và sự an toàn của `<c:out>`

`XSS` (`Cross-Site Scripting`) là lỗ hổng cho phép kẻ tấn công chèn mã độc, thường là JavaScript, vào nội dung trang web. Khi người dùng khác mở trang có chứa đoạn mã đó, trình duyệt có thể thực thi mã độc thay vì chỉ hiển thị văn bản.

So sánh hai cách hiển thị dữ liệu:

- `${keyword}`: in trực tiếp giá trị ra HTML.
- `<c:out value="${keyword}" />`: mặc định có `escapeXml="true"`, nên sẽ chuyển các ký tự đặc biệt thành HTML entity.

Ví dụ nếu `keyword` có giá trị:

```html
<script>alert(1)</script>
```

Khi dùng `${keyword}`, trình duyệt có thể hiểu đây là thẻ script và thực thi mã.

Khi dùng `<c:out value="${keyword}" />`, kết quả sẽ thành:

```html
&lt;script&gt;alert(1)&lt;/script&gt;
```

Lúc này trình duyệt chỉ hiển thị như văn bản thường, không chạy script. Vì vậy, `<c:out>` an toàn hơn khi hiển thị dữ liệu do người dùng nhập vào.

## Câu 2: So sánh `<c:if>` và `<c:choose>`

`<c:if>` dùng cho điều kiện đơn lẻ, tức là chỉ kiểm tra một điều kiện đúng hay sai.

`<c:choose>` dùng khi có nhiều nhánh điều kiện loại trừ nhau, tương tự `if - else if - else` hoặc `switch-case`.

Trong bài này, phần trạng thái vé còn lại gồm nhiều trường hợp:

- Hết vé
- Sắp hết vé
- Còn nhiều vé

Do đó dùng `<c:choose>` là hợp lý hơn vì:

- Code rõ ràng hơn
- Chỉ một nhánh được thực hiện
- Tránh viết nhiều `<c:if>` rời rạc gây khó đọc

## Câu 3: Vai trò của `<c:url>`

Nếu hardcode đường dẫn như:

```html
<a href="/events/1/book">Đặt vé</a>
```

thì khi deploy ứng dụng ở context path khác, ví dụ `/ticketing`, đường dẫn đúng thực tế phải là:

```html
/ticketing/events/1/book
```

Nếu vẫn dùng link hardcode cũ, người dùng có thể gặp lỗi `404`.

`<c:url>` giúp tự động gắn context path của ứng dụng vào URL, nên đường dẫn luôn đúng khi deploy ở các môi trường khác nhau. Ngoài ra, nó còn hỗ trợ URL rewriting trong trường hợp trình duyệt không dùng cookie để lưu session.

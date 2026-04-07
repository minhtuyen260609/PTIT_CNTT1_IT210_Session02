# Báo cáo phân tích

## Câu 1: Tại sao thông báo lỗi đăng nhập nên lưu vào Request Scope?

Thông báo lỗi đăng nhập chỉ có giá trị tại đúng thời điểm người dùng gửi biểu mẫu đăng nhập và hệ thống xử lý yêu cầu đó. Ví dụ, khi người dùng nhập sai tài khoản hoặc mật khẩu rồi nhấn `Submit`, hệ thống chỉ cần hiển thị lỗi cho lần request hiện tại.

Nếu lưu thông báo lỗi vào `Session Scope`, thông báo có thể tiếp tục tồn tại ở các request sau. Khi người dùng tải lại trang hoặc quay lại trang đăng nhập, lỗi cũ vẫn hiện ra dù họ chưa thực hiện đăng nhập lại. Điều này dễ gây hiểu nhầm và làm trải nghiệm người dùng không chính xác.

Vì vậy, `Request Scope` là phù hợp nhất vì nó đảm bảo thông báo lỗi chỉ xuất hiện một lần cho đúng request phát sinh lỗi.

## Câu 2: Tại sao `totalViewCount` phải lưu vào Application Scope?

`Application Scope` (`ServletContext`) là vùng dữ liệu dùng chung cho toàn bộ ứng dụng, tức là tất cả người dùng và tất cả phiên đăng nhập đều truy cập cùng một giá trị.

Biến `totalViewCount` dùng để đếm tổng số lượt xem trang đơn hàng trên toàn hệ thống. Nếu lưu biến này vào `Session Scope`, mỗi người dùng sẽ có một bộ đếm riêng. Khi đó:

- Nhân viên A xem 5 lần sẽ thấy giá trị là `5`.
- Nhân viên B mới truy cập lần đầu sẽ thấy giá trị là `1`.

Kết quả này không phản ánh tổng lượt xem chung của hệ thống. Do đó `totalViewCount` phải đặt trong `Application Scope`.

## Câu 3: Race Condition là gì và cách phòng tránh?

`Race Condition` là tình huống nhiều luồng cùng đọc và ghi lên một dữ liệu dùng chung tại gần như cùng thời điểm, khiến kết quả cuối cùng không còn chính xác.

Ví dụ với biến đếm lượt xem:

1. Luồng A đọc `count = 10`.
2. Luồng B cũng đọc `count = 10`.
3. Luồng A tăng lên `11` và ghi lại.
4. Luồng B cũng tăng lên `11` và ghi lại.

Kết quả đúng lẽ ra phải là `12`, nhưng thực tế chỉ còn `11`. Đây là lỗi mất cập nhật do race condition.

Để phòng tránh, có thể dùng một trong hai cách:

- Dùng `synchronized` để khóa đoạn mã cập nhật biến đếm.
- Dùng lớp thread-safe như `AtomicInteger`.

Trong project này, cách an toàn hơn là lưu `AtomicInteger` trong `Application Scope` và gọi `incrementAndGet()` để tăng bộ đếm theo cách phù hợp với môi trường nhiều request đồng thời.

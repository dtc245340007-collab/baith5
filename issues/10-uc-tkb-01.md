## User Story
**Là một** cán bộ Phòng Đào tạo (hoặc sinh viên),
**tôi muốn** hệ thống tự động sắp xếp thời khóa biểu cho danh sách lớp học phần đã chọn mà không bị trùng lịch,
**để** tiết kiệm thời gian lập lịch thủ công và tối ưu việc sử dụng phòng học cũng như lịch học cá nhân.

## FEAT liên quan
- FEAT ID: FEAT-02 (#4 — Xếp thời khóa biểu tự động)
- NEED ID: NEED-01 (#1)

## Acceptance Criteria
- [ ] Hệ thống nhận đầu vào là danh sách học phần cần xếp lịch cùng ràng buộc phòng học, giảng viên và khung giờ ưu tiên.
- [ ] Thuật toán tạo ra ít nhất 1 phương án thời khóa biểu hợp lệ với 0 xung đột (không trùng phòng, không trùng giảng viên, không trùng lớp sinh viên).
- [ ] Người dùng có thể xem trước thời khóa biểu dạng lưới tuần và so sánh tối đa 3 phương án đề xuất.
- [ ] Cho phép lưu phương án đã chọn và xuất ra file PDF hoặc `.ics`.

## Main Flow (Happy Path)
1. Người dùng chọn học kỳ và danh sách học phần cần xếp thời khóa biểu.
2. Người dùng thiết lập các ràng buộc ưu tiên (ví dụ: tránh học tiết 1, ưu tiên buổi sáng hoặc hạn chế tiết trống).
3. Người dùng nhấn "Tự động xếp lịch".
4. Hệ thống chạy bộ giải ràng buộc (constraint solver) và trả về danh sách phương án không trùng lịch.
5. Người dùng xem trước dạng lưới tuần, chọn phương án tối ưu nhất và nhấn "Áp dụng".

## Exception Flows
1. **Không tìm được phương án thỏa mãn toàn bộ ràng buộc mềm:** Hệ thống thông báo ràng buộc nào gây xung đột và đề xuất nới lỏng ràng buộc mềm (nhưng vẫn giữ chặt ràng buộc cứng không trùng tiết).
2. **Thiếu dữ liệu phòng học/giảng viên:** Hệ thống báo lỗi thiếu dữ liệu nguồn từ FEAT-04 và tạm dừng xếp lịch.

## Pre-conditions
- Danh mục học phần, danh sách phòng học và lịch giảng dạy của giảng viên đã được nhập đầy đủ (phụ thuộc FEAT-04 — hiện đang bị `blocked`).

## Post-conditions
- Phương án thời khóa biểu được lưu ở trạng thái `DRAFT` hoặc `PUBLISHED` trong CSDL.

## Special Requirements (FURPS+)
- #12 SUPL-P-01 (FURPS-P): Thời gian sinh gợi ý lịch cá nhân cho sinh viên <= 2 giây.

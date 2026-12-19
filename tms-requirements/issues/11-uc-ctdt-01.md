## User Story
**Là một** sinh viên,
**tôi muốn** tra cứu khung chương trình đào tạo theo ngành/khóa học kèm trạng thái hoàn thành và điều kiện tiên quyết của từng môn,
**để** tôi chủ động lập kế hoạch đăng ký môn học đúng tiến độ tốt nghiệp.

## FEAT liên quan
- FEAT ID: FEAT-03 (#5 — Tra cứu chương trình đào tạo)
- NEED ID: NEED-02 (#2)

## Acceptance Criteria
- [ ] Sinh viên xem được toàn bộ học phần trong khung CTĐT của ngành mình theo từng học kỳ khuyến nghị (HK1 đến HK8).
- [ ] Mỗi học phần hiển thị: mã môn, tên môn, số tín chỉ, loại (bắt buộc/tự chọn), môn tiên quyết và trạng thái của sinh viên (`Đã đạt`, `Đang học`, `Chưa học`).
- [ ] Hiển thị thanh tiến độ tổng số tín chỉ đã tích lũy so với yêu cầu tốt nghiệp (ví dụ: 78/130 tín chỉ).
- [ ] Hỗ trợ tìm kiếm nhanh theo mã môn hoặc tên môn và lọc theo trạng thái hoàn thành.

## Main Flow (Happy Path)
1. Sinh viên truy cập mục "Chương trình đào tạo" trên cổng TMS.
2. Hệ thống tự động tải khung CTĐT tương ứng với khóa và chuyên ngành của sinh viên đang đăng nhập.
3. Hệ thống ghép dữ liệu bảng điểm và lịch sử đăng ký để gắn nhãn trạng thái cho từng môn học.
4. Sinh viên lọc/tìm kiếm hoặc nhấn vào một môn học để xem chi tiết đề cương tóm tắt và chuỗi môn tiên quyết.

## Exception Flows
1. **Sinh viên học song ngành hoặc chuyển ngành:** Hệ thống hiển thị dropdown cho phép chuyển đổi giữa các khung CTĐT mà sinh viên đang theo học.
2. **Chưa có đề cương chi tiết cho môn mới:** Hệ thống vẫn hiển thị thông tin cơ bản của môn và ghi chú "Đề cương đang được cập nhật".

## Pre-conditions
- Sinh viên đã đăng nhập thành công và được gán đúng mã ngành/khóa tuyển sinh.

## Post-conditions
- Sinh viên nắm rõ danh sách các môn đủ điều kiện đăng ký trong học kỳ kế tiếp.

## Special Requirements (FURPS+)
- FURPS-U (Usability): Giao diện hiển thị tốt trên cả máy tính và điện thoại (responsive) vì khảo sát cho thấy 70% sinh viên tra cứu bằng điện thoại.

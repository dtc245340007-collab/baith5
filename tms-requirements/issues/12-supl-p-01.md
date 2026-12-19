## Loại SUPL
Performance (`FURPS-P`)

## FEAT liên quan
- FEAT-01 (#3): Đăng ký môn học trực tuyến
- FEAT-02 (#4): Xếp thời khóa biểu tự động

## UC liên quan
- #6 UC-DK-01: Sinh viên đăng ký môn học
- #7 UC-DK-02: Sinh viên hủy đăng ký môn học
- #9 UC-DK-04: Kiểm tra điều kiện tiên quyết và cảnh báo trùng lịch
- #10 UC-TKB-01: Tự động xếp thời khóa biểu không trùng lịch

## Mô tả
Hệ thống phải phản hồi trong `<= 2 giây` với tối đa `5.000` người dùng đồng thời (CCU) trong giờ cao điểm đăng ký môn học đầu mỗi học kỳ, không xảy ra lỗi đăng ký vượt sĩ số (race condition) hay mất dữ liệu giao dịch.

## Acceptance Criteria
- [ ] Performance test với JMeter: 5.000 CCU, thời gian phản hồi trung bình `<= 2s`, percentile 95 (`p95`) `<= 3s`, tỉ lệ lỗi (error rate) `< 0.5%`.
- [ ] Kiểm thử đồng thời (concurrency test) xác nhận không có lớp học phần nào bị ghi nhận vượt sĩ số tối đa.
- [ ] Test hiệu năng được thực hiện bắt buộc trên môi trường staging trước mỗi đợt mở cổng đăng ký môn học.

## Cách kiểm thử
- Dùng JMeter script `tests/performance/registration-load-test.jmx`.
- Chạy trên môi trường staging với cấu hình phần cứng tương đương production.
- Ghi nhận báo cáo kết quả JMeter (HTML Dashboard) và đính kèm vào issue trước khi chuyển sang cột `Done`.

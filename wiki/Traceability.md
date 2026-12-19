# Traceability Matrix — TMS (Hệ thống Quản lý Đào tạo ICTU)

> Ma trận truy vết hai chiều **NEED → FEAT → UC → SUPL** cho dự án TMS (tương ứng Bước 8 — Mục 5.3.9c).
> Khi đẩy lên GitHub, sao chép nội dung file này vào trang **GitHub Wiki** có tiêu đề `Traceability` (`https://github.com/OWNER/tms-requirements/wiki/Traceability`).

## 1. Ma trận truy vết tổng hợp

| REQ ID | Loại | NEED | FEAT | UC | SUPL | Priority | Status (Kanban) | Milestone |
|---|---|---|---|---|---|---|---|---|
| #1 | NEED | NEED-01 | #3, #4 | — | — | P0-Critical | In Development | Phase 1 — MVP |
| #2 | NEED | NEED-02 | #5 | — | — | P1-High | In Analysis | Phase 2 — Enhanced |
| #3 | FEAT | NEED-01 (#1) | FEAT-01 | #6, #7, #8, #9 | #12 | P0-Critical | In Development | Phase 1 — MVP |
| #4 | FEAT | NEED-01 (#1) | FEAT-02 | #10 | #12 | P1-High | Backlog (`blocked`) | Phase 1 — MVP |
| #5 | FEAT | NEED-02 (#2) | FEAT-03 | #11 | — | P2-Medium | In Analysis | Phase 2 — Enhanced |
| #6 | UC | NEED-01 (#1) | FEAT-01 (#3) | UC-DK-01 | SUPL-P-01 (#12) | P0-Critical | In Development | Phase 1 — MVP |
| #7 | UC | NEED-01 (#1) | FEAT-01 (#3) | UC-DK-02 | SUPL-P-01 (#12) | P1-High | Specified (`ready-for-dev`) | Phase 1 — MVP |
| #8 | UC | NEED-01 (#1) | FEAT-01 (#3) | UC-DK-03 | — | P2-Medium | Done *(Closed)* | Phase 1 — MVP |
| #9 | UC | NEED-01 (#1) | FEAT-01 (#3) | UC-DK-04 | SUPL-P-01 (#12) | P0-Critical | In Review | Phase 1 — MVP |
| #10 | UC | NEED-01 (#1) | FEAT-02 (#4) | UC-TKB-01 | SUPL-P-01 (#12) | P1-High | Backlog (`blocked`) | Phase 1 — MVP |
| #11 | UC | NEED-02 (#2) | FEAT-03 (#5) | UC-CTDT-01 | — | P2-Medium | In Analysis | Phase 2 — Enhanced |
| #12 | SUPL | NEED-01 (#1) | FEAT-01 (#3), FEAT-02 (#4) | #6, #7, #9, #10 | SUPL-P-01 | P0-Critical | Specified (`ready-for-dev`) | Phase 1 — MVP |

## 2. Cây phân rã truy vết (Traceability Tree)

```text
#1 NEED-01: Tự động hóa đăng ký môn học và xếp thời khóa biểu [Phase 1 — MVP]
├── #3 FEAT-01: Đăng ký môn học trực tuyến [In Development]
│   ├── #6  UC-DK-01: Sinh viên đăng ký môn học [In Development] ──► #12 SUPL-P-01
│   ├── #7  UC-DK-02: Sinh viên hủy đăng ký môn học [Specified / ready-for-dev] ──► #12 SUPL-P-01
│   ├── #8  UC-DK-03: Sinh viên xem lịch sử đăng ký môn học [Done / Closed]
│   └── #9  UC-DK-04: Kiểm tra điều kiện tiên quyết & trùng lịch [In Review] ──► #12 SUPL-P-01
└── #4 FEAT-02: Xếp thời khóa biểu tự động [Backlog / blocked]
    └── #10 UC-TKB-01: Tự động xếp thời khóa biểu không trùng lịch [Backlog / blocked] ──► #12 SUPL-P-01

#2 NEED-02: Minh bạch thông tin đào tạo và tiến độ học tập [Phase 2 — Enhanced]
└── #5 FEAT-03: Tra cứu chương trình đào tạo [In Analysis]
    └── #11 UC-CTDT-01: Tra cứu khung chương trình đào tạo & điều kiện tiên quyết [In Analysis]
```

## 3. Thống kê độ bao phủ (Traceability Coverage)

| Chỉ số | Kết quả | Trạng thái |
|---|---|---|
| Tổng số Issues quản lý | **12** (2 NEED, 3 FEAT, 6 UC, 1 SUPL) | Đạt (yêu cầu tối thiểu >= 8) |
| Tỉ lệ FEAT liên kết với NEED cha | **3/3 (100%)** | Không có GAP |
| Tỉ lệ UC liên kết với FEAT cha (`FEAT ID:`) | **6/6 (100%)** | Không có orphan UC |
| Tỉ lệ SUPL liên kết với FEAT & UC | **1/1 (100%)** | Đầy đủ |
| Số issue đang bị `blocked` | **2** (`#4 FEAT-02`, `#10 UC-TKB-01`) | Đang chờ đặc tả phòng học `FEAT-04` |
| Số issue đã sẵn sàng cho Dev (`Specified` + `ready-for-dev`) | **2** (`#7 UC-DK-02`, `#12 SUPL-P-01`) | Sẵn sàng kéo sang `In Development` |

## 4. Cơ chế kiểm tra tự động

- **Task List trong Epic:** GitHub tự động cập nhật trạng thái checkbox trong `#1`, `#2`, `#3`, `#4`, `#5` khi các issue con được đóng (ví dụ `#8` đã hiển thị `[x]` trong `#3`).
- **Cross-Reference trong Commit & PR:** Developer ghi `Closes #6` trong Pull Request description; workflow `.github/workflows/auto-close-issue.yml` sẽ tự động đóng `#6` khi PR được merge.
- **Kiểm tra GAP hàng tuần:** Workflow `.github/workflows/check-traceability.yml` chạy lúc 9h sáng thứ Hai hàng tuần (`cron: '0 2 * * 1'`) để cảnh báo nếu có UC nào thiếu `FEAT ID:` hoặc issue bị bỏ quên label.

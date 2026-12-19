# TMS - Hệ thống Quản lý Đào tạo (ICTU)

> Repository thực hành **Mục 5.3 — Quản lý yêu cầu với GitHub Issues & Projects** cho dự án **Hệ thống Quản lý Đào tạo (TMS) — ICTU**.

## Thông tin dự án

- **Môn học:** Phân tích và Quản lý Yêu cầu (AMS331)
- **Thời gian:** 12 tháng
- **Team:** 12 người (3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead)
- **Mô hình:** Hybrid (upfront planning + Agile/Scrum)

## Cấu trúc quản lý yêu cầu

### Phân cấp yêu cầu

- **NEED** → Milestone + Epic issue (vd: `NEED-01`: Tự động hóa đăng ký môn)
- **FEAT** → Label `feature` + Epic issue (chứa Task List liên kết các UC con)
- **UC** → Issue với label `use-case` (mention FEAT cha trong mục `FEAT liên quan`)
- **SUPL** → Issue với label `non-functional` + label `FURPS-*` (liên kết FEAT và UC liên quan)

### Trạng thái yêu cầu

| Cột Projects | Ý nghĩa | Label tương ứng |
|---|---|---|
| **Backlog** | Chưa được ưu tiên cho sprint hiện tại hoặc đang bị chặn | `blocked` (nếu bị chặn) |
| **In Analysis** | BA đang phân tích, làm rõ, viết acceptance criteria | `needs-analysis` |
| **Specified** | Đã có acceptance criteria, sẵn sàng cho developer | `ready-for-dev` |
| **In Development** | Developer đang code (có branch/PR liên kết) | `in-progress` |
| **In Review** | QA đang test; PR đang được review | `in-progress` |
| **Done** | Đã hoàn thành, đã merge, đã deploy và verify | *(Issue Closed)* |

### Milestones (Baseline theo Phase)

| Milestone | Thời gian dự kiến | Phạm vi |
|---|---|---|
| **Phase 1 — MVP** | Tháng 1–4 | NEED-01 + FEAT-01, FEAT-02, FEAT-04. UC cốt lõi: Đăng ký môn, Xếp TKB, Đăng nhập. |
| **Phase 2 — Enhanced** | Tháng 5–8 | NEED-02 + FEAT-03. UC mở rộng: Tra cứu CTĐT, Xem lịch sử, Dashboard. |
| **Phase 3 — Advanced** | Tháng 9–12 | NEED-03 + FEAT-05. UC nâng cao: Cảnh báo học vụ, Báo cáo phân tích, AI suggestions. |

### Traceability

- Mỗi Epic **NEED** chứa task list liên kết đến các **FEAT** con.
- Mỗi Epic **FEAT** chứa task list liên kết đến các **UC** con.
- Mỗi **UC** issue ghi rõ `FEAT ID:` và mention FEAT cha (`#3`, `#4`, `#5`, ...) cùng NEED tương ứng.
- Mỗi **SUPL** issue ghi rõ loại FURPS+ và liên kết đến FEAT/UC chịu tác động.
- Mỗi **PR (Pull Request)** phải mention ít nhất 1 issue (vd: `Closes #6`) để GitHub Actions tự động cập nhật trạng thái.
- Workflow `.github/workflows/check-traceability.yml` chạy định kỳ 9h sáng thứ Hai hàng tuần để tự động phát hiện UC không liên kết FEAT (orphan UC).

### Liên kết nhanh

> **Lưu ý:** Thay `OWNER` bằng tên tài khoản GitHub của bạn (hoặc chạy `powershell -ExecutionPolicy Bypass -File scripts/setup-github-rm.ps1 -Owner <username> -UpdatePlaceholders`).

- [📋 Kanban Board — TMS Requirement Tracker](https://github.com/OWNER/tms-requirements/projects/1)
- [📝 Issue Templates (Tạo yêu cầu mới)](https://github.com/OWNER/tms-requirements/issues/new/choose)
- [📊 Traceability Matrix (Wiki)](https://github.com/OWNER/tms-requirements/wiki/Traceability) | [Bản cục bộ trong repo](./wiki/Traceability.md)
- [⚙️ GitHub Actions Workflows](https://github.com/OWNER/tms-requirements/actions)

## Cấu trúc thư mục repository

```text
tms-requirements/
├── README.md                              # Trang chủ quản lý yêu cầu dự án TMS
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── feature-request.md             # Template 1: Feature Request (FEAT)
│   │   ├── user-story.md                  # Template 2: User Story (UC)
│   │   ├── bug-report.md                  # Template 3: Bug Report
│   │   ├── change-request.md              # Template 4: Change Request (CR)
│   │   └── config.yml                     # Cấu hình trang New Issue & contact links
│   └── workflows/
│       ├── label-issue.yml                # Tự động gán label needs-analysis (trừ bug)
│       ├── auto-close-issue.yml           # Tự động đóng issue khi PR liên kết được merge
│       └── check-traceability.yml         # Kiểm tra traceability định kỳ mỗi tuần
├── config/
│   ├── labels.json                        # Bộ 21 Labels chuẩn (Bảng 5.5)
│   ├── milestones.json                    # 3 Milestones theo 3 phase (Bảng 5.6)
│   └── kanban-board.json                  # Đặc tả GitHub Project Kanban 6 cột & Built-in Automation
├── issues/
│   ├── manifest.json                      # Danh mục 12 Issues (2 NEED, 3 FEAT, 6 UC, 1 SUPL)
│   ├── 01-need-01.md                      # #1  NEED-01 (Epic)
│   ├── 02-need-02.md                      # #2  NEED-02 (Epic)
│   ├── 03-feat-01.md                      # #3  FEAT-01 (Epic)
│   ├── 04-feat-02.md                      # #4  FEAT-02 (Epic)
│   ├── 05-feat-03.md                      # #5  FEAT-03 (Epic)
│   ├── 06-uc-dk-01.md                     # #6  UC-DK-01
│   ├── 07-uc-dk-02.md                     # #7  UC-DK-02
│   ├── 08-uc-dk-03.md                     # #8  UC-DK-03 (Done/Closed)
│   ├── 09-uc-dk-04.md                     # #9  UC-DK-04 (In Review)
│   ├── 10-uc-tkb-01.md                    # #10 UC-TKB-01 (Blocked)
│   ├── 11-uc-ctdt-01.md                   # #11 UC-CTDT-01 (In Analysis)
│   └── 12-supl-p-01.md                    # #12 SUPL-P-01 (FURPS-P)
├── wiki/
│   └── Traceability.md                    # Ma trận truy vết NEED -> FEAT -> UC -> SUPL
├── scripts/
│   └── setup-github-rm.ps1                # Script PowerShell tự động đẩy Labels, Milestones, Issues lên GitHub
└── docs/
    └── HUONG_DAN_THUC_HANH.md             # Hướng dẫn từng bước triển khai lên GitHub & cấu hình Projects
```

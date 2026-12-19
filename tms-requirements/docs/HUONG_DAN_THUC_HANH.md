# Hướng dẫn triển khai Mục 5.3 lên GitHub (Từng bước)

Tài liệu này hướng dẫn bạn đưa toàn bộ repository **`tms-requirements`** đã chuẩn bị sẵn lên GitHub và hoàn thành đầy đủ **8 nhiệm vụ của Mục 5.3.10**.

---

## Kiểm tra nhanh những gì đã được chuẩn bị sẵn trong `tms-requirements/`

| Nhiệm vụ 5.3.10 | Trạng thái cục bộ | File tương ứng |
|---|---|---|
| **1. Tạo 4 Issue Templates + `config.yml`** | Đã hoàn thiện 100% | `.github/ISSUE_TEMPLATE/*.md`, `config.yml` |
| **2. Tạo bộ 21 Labels đầy đủ** | Đã chuẩn bị dữ liệu + script đẩy tự động | `config/labels.json`, `scripts/setup-github-rm.ps1` |
| **3. Tạo 3 Milestones cho 3 phase** | Đã chuẩn bị dữ liệu + script đẩy tự động | `config/milestones.json`, `scripts/setup-github-rm.ps1` |
| **4. Tạo >= 8 Issues (đã tạo 12 Issues)** | Đã viết đủ 2 NEED, 3 FEAT, 6 UC, 1 SUPL | `issues/01..12-*.md`, `issues/manifest.json` |
| **5. GitHub Project Kanban 6 cột** | Đã đặc tả chi tiết cột và vị trí 12 issues | `config/kanban-board.json` |
| **6. Built-in Automation** | Đã đặc tả đủ 4 rule cấu hình trên web | `config/kanban-board.json` |
| **7. Thiết lập Traceability** | Đã gắn Task List (NEED→FEAT→UC) + `FEAT ID:` + Wiki Matrix | `issues/*.md`, `wiki/Traceability.md` |
| **8. GitHub Actions "Check Traceability"** | Đã viết đủ 3 workflow hợp lệ sẵn sàng chạy | `.github/workflows/*.yml` |

---

## Bước A: Tạo repository trên GitHub và đẩy code lên (5.3.2 & 5.3.3 & 5.3.8)

1. Truy cập [https://github.com/new](https://github.com/new) và đăng nhập tài khoản GitHub của bạn.
2. Điền thông tin:
   - **Repository name:** `tms-requirements`
   - **Description:** `Quản lý yêu cầu cho dự án Hệ thống Quản lý Đào tạo (TMS) — ICTU`
   - **Visibility:** `Public` (để giảng viên/bạn học xem được) hoặc `Private`.
   - **Lưu ý:** **KHÔNG** tích `Add a README file` (vì thư mục cục bộ đã có sẵn `README.md` và lịch sử Git).
3. Nhấn **Create repository**.
4. Mở PowerShell tại thư mục `d:\Download\Bai5-ThucHanh\tms-requirements` và chạy (thay `<USERNAME>` bằng tên tài khoản GitHub của bạn):

```powershell
# Cập nhật link OWNER -> username thật trong README.md, config.yml, Traceability.md
powershell -ExecutionPolicy Bypass -File .\scripts\setup-github-rm.ps1 -Owner "<USERNAME>" -UpdatePlaceholders -DryRun
# (Bỏ -DryRun sau khi tạo token ở Bước B, hoặc tự thay OWNER bằng username)

git remote add origin https://github.com/<USERNAME>/tms-requirements.git
git branch -M main
git push -u origin main
```

Sau khi push thành công:
- Vào tab **Issues → New issue**: bạn sẽ thấy ngay 4 Issue Templates (Feature Request, User Story, Bug Report, Change Request) và 3 liên kết nhanh từ `config.yml` (và nút tạo blank issue đã bị ẩn).
- Vào tab **Actions**: bạn sẽ thấy đủ 3 workflow (`Auto-label new issues`, `Auto-close linked issues on PR merge`, `Check Traceability`).

---

## Bước B: Tự động tạo 21 Labels, 3 Milestones và 12 Issues (5.3.4 – 5.3.6)

### Cách 1 (Nhanh nhất — Tự động bằng PowerShell Script)

1. Tạo một **Personal Access Token (classic)** trên GitHub:
   - Vào **GitHub Settings → Developer settings → Personal access tokens → Tokens (classic) → Generate new token (classic)**.
   - Tích chọn scope **`repo`** (đủ quyền tạo labels, milestones, issues).
   - Copy chuỗi token (dạng `ghp_...`).
2. Chạy lệnh sau trong PowerShell tại thư mục `tms-requirements`:

```powershell
$env:GITHUB_TOKEN = "ghp_DAN_TOKEN_CUA_BAN_VAO_DAY"
powershell -ExecutionPolicy Bypass -File .\scripts\setup-github-rm.ps1 -Owner "<USERNAME>" -UpdatePlaceholders
```

3. Sau khi script cập nhật `OWNER`, commit và push lại phần thay đổi link:

```powershell
git add README.md .github/ISSUE_TEMPLATE/config.yml wiki/Traceability.md
git commit -m "chore: update GitHub OWNER links"
git push
```

### Cách 2 (Tạo thủ công trên giao diện Web GitHub)

Nếu không muốn tạo PAT, bạn có thể mở trực tiếp các file sau và copy/paste lên web GitHub theo thứ tự:
1. Tab **Issues → Labels**: tạo 21 nhãn đúng tên, mã màu và mô tả trong `config/labels.json`.
2. Tab **Issues → Milestones**: tạo 3 milestones theo `config/milestones.json`.
3. Tab **Issues → New issue**: tạo lần lượt 12 issues theo đúng thứ tự `#1` đến `#12` trong `issues/manifest.json` (dán nội dung từ `issues/01-need-01.md` đến `issues/12-supl-p-01.md`), sau đó đóng issue `#8` (`UC-DK-03`) để hoàn tất trạng thái `Done`.

---

## Bước C: Tạo GitHub Project Kanban 6 cột & Built-in Automation (5.3.7 & 5.3.8a)

1. Vào tab **Projects** trong repository `tms-requirements` (hoặc trang cá nhân) → nhấn **New project** → chọn template **Kanban**.
2. Đặt tên project: **`TMS — Requirement Tracker`**.
3. Đổi/thêm các cột (field **Status**) để có đủ **6 cột** theo đúng thứ tự:
   1. `Backlog`
   2. `In Analysis`
   3. `Specified`
   4. `In Development`
   5. `In Review`
   6. `Done`
4. Thêm toàn bộ **12 issues** (`#1` đến `#12`) vào board và sắp xếp vào từng cột theo đúng sơ đồ sau (khớp `config/kanban-board.json`):
   - **Backlog (2):** `#4` FEAT-02 (`blocked`), `#10` UC-TKB-01 (`blocked`)
   - **In Analysis (3):** `#2` NEED-02, `#5` FEAT-03, `#11` UC-CTDT-01
   - **Specified (2):** `#7` UC-DK-02 (`ready-for-dev`), `#12` SUPL-P-01 (`ready-for-dev`)
   - **In Development (3):** `#1` NEED-01, `#3` FEAT-01, `#6` UC-DK-01
   - **In Review (1):** `#9` UC-DK-04
   - **Done (1):** `#8` UC-DK-03 *(Closed)*
5. Thiết lập **Built-in Automation** (trong trang Project → nhấn biểu tượng `...` góc trên bên phải → **Workflows**):
   - **Auto-add to project:** Bật (`Enabled`), chọn repo `tms-requirements`, nhập bộ lọc `is:issue label:use-case` → set `Status = Backlog`.
   - **Item closed:** Bật (`Enabled`) → khi issue đóng, tự động set `Status = Done`.
   - **Pull request merged:** Bật (`Enabled`) → khi PR merge, tự động set `Status = In Review`.
   - **Item reopened:** Bật (`Enabled`) → khi issue mở lại, tự động set `Status = In Analysis`.

---

## Bước D: Tạo Wiki Traceability & Kiểm thử GitHub Actions (5.3.8b & 5.3.9)

1. **Tạo GitHub Wiki Traceability Matrix:**
   - Vào tab **Settings → Features**, đảm bảo đã tích bật **Wikis**.
   - Vào tab **Wiki → Create the first page**.
   - Đặt tiêu đề trang là `Traceability` (để URL là `.../wiki/Traceability` khớp với `config.yml`).
   - Dán toàn bộ nội dung file `wiki/Traceability.md` và nhấn **Save page**.
2. **Chạy thử workflow `Check Traceability`:**
   - Vào tab **Actions → Check Traceability → Run workflow → Run workflow**.
   - Kết quả kỳ vọng: Job chạy thành công (màu xanh), Step Summary hiển thị `✅ Tất cả UC đều đã liên kết FEAT cha` và `✅ Tất cả issue đang mở đều đã có label`.
   - *(Tùy chọn kiểm chứng phát hiện GAP)*: Thử tạo 1 issue UC nháp không ghi `FEAT ID: FEAT-XX`, chạy lại `Check Traceability` → workflow sẽ báo cảnh báo và liệt kê đúng issue UC mồ côi đó.
3. **Chụp ảnh màn hình nộp bài (phục vụ Câu 1 Tự kiểm tra):**
   - Chụp toàn cảnh Kanban board **TMS — Requirement Tracker** hiển thị rõ 6 cột và 12 thẻ issue (kèm nhãn `blocked`, `ready-for-dev`, `P0-Critical`...).
   - Chèn ảnh chụp vào báo cáo `BaiLam_5.3_TuKiemTra.md` nếu nộp bản PDF/Word cho giảng viên.

# Báo cáo Thực hành & Tự kiểm tra — Mục 5.3: Quản lý yêu cầu với GitHub Issues & Projects

- **Môn học:** Phân tích và Quản lý Yêu cầu (AMS331) — ICTU
- **Dự án thực hành:** Hệ thống Quản lý Đào tạo (TMS — Training Management System)
- **Repository:** `tms-requirements/`

---

## Phần I. Tổng kết 8 nhiệm vụ thực hành (Mục 5.3.10)

| STT | Nhiệm vụ theo giáo trình (5.3.10) | Kết quả đã triển khai trong `tms-requirements/` |
|---|---|---|
| **1** | Tạo đầy đủ 4 Issue Templates và file `config.yml` | Đã tạo đủ trong `.github/ISSUE_TEMPLATE/`: `feature-request.md`, `user-story.md`, `bug-report.md`, `change-request.md` và `config.yml` (`blank_issues_enabled: false` + 3 contact links). |
| **2** | Tạo bộ Labels đầy đủ (Loại yêu cầu, NEED, Ưu tiên, Trạng thái, FURPS+) | Đã định nghĩa trọn bộ **21 Labels** chuẩn Bảng 5.5 trong `config/labels.json` kèm script đồng bộ `scripts/setup-github-rm.ps1`. |
| **3** | Tạo 3 Milestones cho 3 phase của TMS | Đã định nghĩa đủ **3 Milestones** (`Phase 1 — MVP`, `Phase 2 — Enhanced`, `Phase 3 — Advanced`) theo Bảng 5.6 trong `config/milestones.json`. |
| **4** | Tạo ít nhất 8 Issues: 2 NEED, 3 FEAT, 3 UC | Đã tạo **12 Issues** đầy đủ theo template chuẩn (`issues/01..12-*.md` + `issues/manifest.json`): **2 NEED** (`#1`–`#2`), **3 FEAT** (`#3`–`#5`), **6 UC** (`#6`–`#11`), **1 SUPL** (`#12`). |
| **5** | Tạo GitHub Project Kanban 6 cột và thêm tất cả issues vào board | Đã đặc tả board **`TMS — Requirement Tracker`** gồm 6 cột (`Backlog`, `In Analysis`, `Specified`, `In Development`, `In Review`, `Done`) và phân bổ đủ 12 issues trong `config/kanban-board.json`. |
| **6** | Thiết lập Built-in Automation (`use-case` → project; `closed` → Done) | Đã đặc tả 4 rule Built-in Automation (`Auto-add to project`, `Item closed`, `Pull request merged`, `Item reopened`) trong `config/kanban-board.json` và hướng dẫn cấu hình chi tiết ở `docs/HUONG_DAN_THUC_HANH.md`. |
| **7** | Thiết lập Traceability (Task List trong FEAT, mention FEAT trong UC) | Mỗi NEED có Task List trỏ tới FEAT con; mỗi FEAT có Task List trỏ tới các UC con (`#8` đã đánh dấu `[x]`); mỗi UC ghi rõ `FEAT ID: FEAT-0X (#N)`; kèm ma trận truy vết tổng hợp `wiki/Traceability.md`. |
| **8** | *(Nâng cao)* Tạo GitHub Actions workflow `"Check Traceability"` chạy hàng tuần | Đã tạo `.github/workflows/check-traceability.yml` (cron 9h sáng thứ Hai giờ VN = `0 2 * * 1` UTC + `workflow_dispatch`) cùng 2 workflow bổ trợ `label-issue.yml` và `auto-close-issue.yml`. |

---

## Phần II. Trả lời 5 câu hỏi Tự kiểm tra (Trang 26)

### Câu 1. Phân tích Kanban Board `TMS — Requirement Tracker`

> *(Lưu ý khi nộp bản báo cáo: sau khi đẩy repo lên GitHub và thiết lập board theo `docs/HUONG_DAN_THUC_HANH.md`, chèn ảnh chụp màn hình Kanban Board vào vị trí dưới đây.)*

```text
+------------------+-------------------+-------------------+-------------------+----------------+---------------+
| Backlog (2)      | In Analysis (3)   | Specified (2)     | In Development(3) | In Review (1)  | Done (1)      |
+------------------+-------------------+-------------------+-------------------+----------------+---------------+
| #4  FEAT-02      | #2  NEED-02       | #7  UC-DK-02      | #1  NEED-01       | #9  UC-DK-04   | #8  UC-DK-03  |
|   [blocked]      |   [needs-analysis]|   [ready-for-dev] |   [in-progress]   |   [in-progress]|   [Closed]    |
|                  |                   |                   |                   |                |               |
| #10 UC-TKB-01    | #5  FEAT-03       | #12 SUPL-P-01     | #3  FEAT-01       |                |               |
|   [blocked]      |   [needs-analysis]|   [ready-for-dev] |   [in-progress]   |                |               |
|                  |                   |                   |                   |                |               |
|                  | #11 UC-CTDT-01    |                   | #6  UC-DK-01      |                |               |
|                  |   [needs-analysis]|                   |   [in-progress]   |                |               |
+------------------+-------------------+-------------------+-------------------+----------------+---------------+
```

**(a) Số lượng issue trong mỗi cột (Tổng: 12 issues):**

| Cột Kanban | Số lượng | Danh sách Issues |
|---|---:|---|
| **Backlog** | 2 | `#4` FEAT-02, `#10` UC-TKB-01 |
| **In Analysis** | 3 | `#2` NEED-02, `#5` FEAT-03, `#11` UC-CTDT-01 |
| **Specified** | 2 | `#7` UC-DK-02, `#12` SUPL-P-01 |
| **In Development** | 3 | `#1` NEED-01, `#3` FEAT-01, `#6` UC-DK-01 |
| **In Review** | 1 | `#9` UC-DK-04 |
| **Done** | 1 | `#8` UC-DK-03 *(đã đóng — Closed)* |

**(b) Các issue đang bị `blocked`:**
- Có **2 issue** đang bị chặn, dễ dàng nhận diện nhờ nhãn màu đỏ **`blocked`** (`#D73A4A`) và bộ lọc `label:blocked`:
  1. **`#4` `[FEAT] FEAT-02: Xếp thời khóa biểu tự động`**
  2. **`#10` `[UC] UC-TKB-01: Tự động xếp thời khóa biểu không trùng lịch`**
- **Nguyên nhân chặn (dependency):** Cả hai yêu cầu đều phụ thuộc vào dữ liệu danh mục môn học và phòng học của `FEAT-04` chưa hoàn tất đặc tả, đồng thời cần đồng bộ danh sách lớp học phần từ `#3 FEAT-01`.

**(c) Làm sao để biết issue nào đã sẵn sàng cho Developer?**
Một issue được xem là sẵn sàng để Developer nhận làm (Definition of Ready) khi thỏa mãn đồng thời 3 dấu hiệu rõ ràng trên hệ thống:
1. **Vị trí trên Kanban board:** Issue đang nằm trong cột **`Specified`** (đã đi qua bước `In Analysis` của BA).
2. **Nhãn trạng thái:** Issue được gắn label **`ready-for-dev`** (màu xanh ngọc `#006B75`) và **không** gắn label `blocked` hay `needs-analysis` (có thể lọc nhanh bằng `label:ready-for-dev -label:blocked`).
3. **Đầy đủ nội dung đặc tả bên trong issue:** Có đủ `FEAT ID` liên kết cha, `Acceptance Criteria` rõ ràng có thể kiểm thử được, `Main Flow`, `Exception Flows`, `Pre/Post-conditions` và `Special Requirements` (nếu có).
- Trên board TMS hiện tại, có **2 issue đã sẵn sàng cho Developer**: **`#7` (`UC-DK-02: Sinh viên hủy đăng ký môn học`)** và **`#12` (`SUPL-P-01: Hiệu năng phản hồi <= 2s với 5.000 CCU`)**.

---

### Câu 2. So sánh Issue Template và GitHub Actions trong việc duy trì chất lượng yêu cầu

#### Bảng so sánh

| Tiêu chí | Issue Template (`.github/ISSUE_TEMPLATE/`) | GitHub Actions (`.github/workflows/`) |
|---|---|---|
| **Bản chất cơ chế** | **Phòng ngừa (Preventive)** — chuẩn hóa đầu vào ngay lúc người dùng tạo yêu cầu. | **Phát hiện & Tự động hóa (Detective / Corrective)** — kiểm tra, xử lý và thực thi quy tắc xuyên suốt vòng đời issue. |
| **Thời điểm tác động** | Trước và tại thời điểm tạo issue mới trên giao diện web. | Sau khi sự kiện xảy ra (`issues`, `pull_request`), theo lịch định kỳ (`schedule`) hoặc kích hoạt thủ công (`workflow_dispatch`). |
| **Vấn đề giải quyết** | - Tránh mỗi người viết yêu cầu một kiểu (mỗi BA một format).<br>- Gợi ý sẵn các trường bắt buộc (User Story, `FEAT ID`, Acceptance Criteria, Impact Analysis).<br>- Gắn sẵn tiền tố tiêu đề (`[UC]`, `[FEAT]`, `[CR]`) và nhãn mặc định. | - Tự động gán/bù nhãn theo logic điều kiện (vd: trừ `bug`).<br>- Kiểm tra nội dung thực tế sau khi submit để phát hiện GAP (vd: UC quên điền `FEAT ID`, issue thiếu label).<br>- Liên kết vòng đời yêu cầu với CI/CD (tự đóng issue khi PR merge, chuyển cột Kanban). |
| **Hạn chế chính** | Không có khả năng kiểm tra nội dung người dùng nhập (người dùng có thể xóa mục hoặc để trống comment `<!-- ... -->`), và bị bỏ qua nếu tạo issue qua CLI/API. | Phát hiện sai sót *sau khi* issue đã được tạo; cần kỹ năng viết YAML/script để thiết lập và bảo trì. |

#### Có thể dùng một trong hai mà không cần cái kia không?
- **Về mặt kỹ thuật:** Có thể dùng riêng lẻ từng công cụ.
- **Về mặt quản lý chất lượng RE thực tế:** **Không nên chỉ dùng một trong hai**, vì chúng bổ trợ cho nhau theo mô hình **phòng thủ nhiều lớp**:
  - *Nếu chỉ dùng Issue Template mà không có GitHub Actions:* Dữ liệu đầu vào có khung chuẩn, nhưng không ai ngăn được việc bỏ trống `FEAT ID`, quên cập nhật trạng thái khi merge PR, hay phát hiện orphan UC khi dự án tăng lên 50–80 UC.
  - *Nếu chỉ dùng GitHub Actions mà không có Issue Template:* Người tạo issue không biết phải viết những mục nào nên mỗi issue mỗi kiểu; workflow sẽ liên tục báo lỗi gây khó chịu và mất thời gian sửa lại.
- **Kết luận:** Cần kết hợp **Issue Template** (hướng dẫn làm đúng ngay từ đầu) + **GitHub Actions** (kiểm tra tuân thủ và tự động hóa vận hành).

---

### Câu 3. Phát hiện đồng nghiệp tạo UC mới nhưng quên liên kết FEAT cha và không gán label

Khi đồng nghiệp tạo một UC mới (ví dụ tạo qua GitHub CLI/API hoặc tự gỡ label mặc định) mà **quên liên kết `FEAT ID`** và **không gán label**, hệ thống GitHub RM của TMS sẽ phát hiện và xử lý qua **3 lớp phối hợp**:

1. **Lớp 1 — GitHub Projects Built-in Automation (Tín hiệu thiếu đồng bộ trên Board):**
   - Rule `Auto-add to project` được cấu hình theo bộ lọc `is:issue label:use-case` → cột `Backlog`.
   - Vì issue mới **không có label `use-case`**, issue sẽ **không xuất hiện trên Kanban board**. Điều này tạo ra độ lệch giữa tổng số issue mở ở tab *Issues* và số thẻ trên board *TMS — Requirement Tracker*.

2. **Lớp 2 — GitHub Actions (Tự động bù nhãn tức thời & Quét GAP định kỳ):**
   - **Tức thời khi vừa tạo issue (`label-issue.yml`):** Khi sự kiện `issues: [opened]` kích hoạt, workflow kiểm tra tiêu đề. Nếu tiêu đề có tiền tố `[UC]`, workflow tự động gắn label `use-case` và `needs-analysis` (nhờ đó kích hoạt tiếp Built-in Automation đưa issue vào cột `Backlog`). Ngay cả khi không có tiền tố `[UC]`, workflow vẫn gắn `needs-analysis` (vì không phải `bug`) để đưa vào danh sách BA cần xem xét.
   - **Định kỳ hàng tuần / chạy thủ công (`check-traceability.yml`):**
     - Truy vấn 1 kiểm tra mọi issue có label `use-case` xem phần body có khớp mẫu `FEAT ID:\s*FEAT-\d+` hay không → phát hiện chính xác **orphan UC** (chưa liên kết FEAT cha).
     - Truy vấn 2 quét toàn bộ issue mở có `labels | length == 0` → bắt trọn các issue **quên gán label** (trong trường hợp không có tiền tố tiêu đề hoặc workflow tự động gán bị tắt).
     - Khi phát hiện vi phạm, workflow ghi rõ danh sách `#number: title` vào **Job Summary**, tạo cảnh báo `::warning::` và kết thúc ở trạng thái lỗi (`exit 1`) để GitHub tự gửi email/thông báo cho RE Lead.

3. **Lớp 3 — Quy trình thủ công (Triage & Backlog Refinement):**
   - Ngoài cấu hình `blank_issues_enabled: false` trong `config.yml` để hạn chế tối đa việc tạo issue trống trên web, vào mỗi buổi **Triage / Backlog Refinement hàng tuần**, BA Lead và RE Lead thực hiện kiểm tra nhanh bằng GitHub Search:
     - `is:issue is:open no:label` (tìm issue thiếu nhãn)
     - `is:issue is:open no:project` (tìm issue bị lọt ngoài Kanban board)
   - BA yêu cầu người tạo bổ sung `FEAT ID`, kiểm tra đầy đủ Acceptance Criteria, thêm checkbox UC đó vào Task List của Epic FEAT cha và cập nhật `wiki/Traceability.md` trước khi cho phép chuyển sang cột `Specified` (`ready-for-dev`).

---

### Câu 4. Thiết kế GitHub Actions workflow tự động gán `needs-analysis` (trừ `bug`)

Yêu cầu: Tự động gán label `needs-analysis` cho tất cả issue mới tạo **trừ** các issue có label `bug` (vì bug cần xử lý ngay, không qua bước phân tích nghiệp vụ).

File YAML hoàn chỉnh (đã lưu và mở rộng thêm nhận diện tiền tố loại yêu cầu tại `tms-requirements/.github/workflows/label-issue.yml`; phiên bản gọn tập trung đúng yêu cầu Câu 4 như sau):

```yaml
name: Auto-label Needs Analysis (Exclude Bugs)

on:
  issues:
    types: [opened]

permissions:
  issues: write

jobs:
  assign-needs-analysis:
    runs-on: ubuntu-latest
    steps:
      - name: Add needs-analysis label if issue is not a bug
        uses: actions/github-script@v7
        with:
          github-token: ${{ secrets.GITHUB_TOKEN }}
          script: |
            const issue = context.payload.issue;
            const labels = (issue.labels || []).map((l) => l.name.toLowerCase());

            // Bỏ qua nếu issue đã có label 'bug' hoặc tiêu đề bắt đầu bằng '[BUG]'
            const isBug = labels.includes('bug') || /^\[BUG\]/i.test((issue.title || '').trim());
            if (isBug) {
              core.info(`Issue #${issue.number} là bug -> bỏ qua gắn label needs-analysis.`);
              return;
            }

            // Không gắn trùng nếu template đã gắn sẵn 'needs-analysis'
            if (labels.includes('needs-analysis')) {
              core.info(`Issue #${issue.number} đã có sẵn label needs-analysis.`);
              return;
            }

            await github.rest.issues.addLabels({
              owner: context.repo.owner,
              repo: context.repo.repo,
              issue_number: issue.number,
              labels: ['needs-analysis']
            });

            core.info(`Đã tự động gán label 'needs-analysis' cho issue #${issue.number}.`);
```

**Giải thích thiết kế:**
- `on: issues: types: [opened]`: Chỉ chạy một lần khi issue mới được tạo.
- `permissions: issues: write`: Tuân thủ nguyên tắc quyền tối thiểu (least privilege) để `GITHUB_TOKEN` có quyền gắn label.
- Xử lý cả hai trường hợp: issue có sẵn label `bug` (từ `bug-report.md`) hoặc người dùng viết `[BUG]` ở tiêu đề nhưng quên gắn label; đồng thời tránh gọi API thừa nếu template (`feature-request.md`, `user-story.md`) đã gắn sẵn `needs-analysis`.

---

### Câu 5. Đánh giá khả năng đáp ứng của GitHub Issues & Projects cho TMS (12 người, 80 UC)

#### 1. GitHub Issues & Projects có thực sự đáp ứng được không?
- Dự án TMS có **12 thành viên**, thời gian **12 tháng**, ước tính **50–80 UC** và **30–50 SUPL** (tổng khoảng **80–130 yêu cầu**). Theo quy tắc kinh nghiệm trong Mục 5.1.5 và 5.2.2, quy mô này nằm ngay **vùng giao thoa giữa nhóm nhẹ (30–100 yêu cầu, 5–15 người)** và **nhóm trung bình (100–500 yêu cầu)**.
- **Đánh giá:** GitHub Issues & Projects **có thể đáp ứng tốt ở giai đoạn MVP (Phase 1) và nếu team có kỷ luật cao kết hợp GitHub Actions**, đặc biệt hấp dẫn vì **miễn phí 100%** (tiết kiệm khoảng \$100–\$200/tháng so với Jira Standard/Premium cho 12 người) và **tích hợp Git/PR/CI-CD liền mạch**. Tuy nhiên, khi TMS mở rộng sang Phase 2–3 (chạm mốc 80 UC + 50 SUPL + hàng trăm bug/change request), GitHub sẽ **bắt đầu quá tải ở khía cạnh quy trình và báo cáo**.

#### 2. Những hạn chế trở nên rõ rệt nhất khi dự án phát triển
1. **Không có Workflow Engine (thiếu Validators & Conditions):** Các cột trên GitHub Projects Kanban là thủ công — không ngăn được việc một thành viên kéo UC từ `Backlog` thẳng sang `In Development` khi chưa có Acceptance Criteria, chưa qua BA duyệt, hay thiếu `FEAT ID`.
2. **Quá tải Labels để mô phỏng Custom Fields ("Label Explosion"):** Khi có 80 UC, 50 SUPL, nhiều NEED, nhiều module và mức độ ưu tiên MoSCoW/Kano, việc mô phỏng mọi thuộc tính bằng Labels khiến danh sách nhãn rối rắm, khó truy vấn kết hợp nhiều điều kiện như JQL trong Jira.
3. **Traceability thủ công dễ lệch pha:** Task list trong Epic và bảng Wiki `Traceability.md` đòi hỏi cập nhật thủ công; khi số lượng UC + SUPL vượt 100, việc rà soát liên kết nhiều-nhiều (SUPL ↔ nhiều UC ↔ nhiều FEAT ↔ Test Case) trở nên tốn công và dễ bỏ sót GAP.
4. **Báo cáo & Dashboard cho Stakeholder hạn chế:** PO và Ban Giám hiệu ICTU cần biểu đồ Burndown, Cumulative Flow, tỉ lệ hoàn thành theo NEED/MoSCoW và báo cáo gửi định kỳ qua email — các tính năng này GitHub không cung cấp sẵn mạnh như Jira.
5. **Change Control (CCB) & Baseline chưa chặt chẽ:** Milestone không có cơ chế khóa cứng (formal baseline freeze) hay quy trình phê duyệt nhiều cấp cho Change Request, nên khả năng audit cho các thay đổi phạm vi lớn còn hạn chế.

#### 3. Giải pháp khắc phục những hạn chế đó
- **Hướng 1 — Tối ưu hóa ngay trên hệ sinh thái GitHub (khi ngân sách hạn chế — Phương án A):**
  1. *Giảm tải Labels bằng Custom Fields của GitHub Projects (V2):* Chuyển các thuộc tính `Priority`, `MoSCoW`, `NEED`, `Story Points`, `Sprint` sang **Custom Fields** và tạo nhiều **Saved Views** trên GitHub Projects (View theo Status, View bảng theo FEAT, View lọc `blocked`) thay vì chỉ dùng nhãn.
  2. *Bù đắp Workflow Validator bằng GitHub Actions:* Viết thêm workflow tự động kiểm tra Definition of Ready (vd: chặn/cảnh báo nếu gán `ready-for-dev` nhưng body thiếu checkbox Acceptance Criteria hoặc thiếu `FEAT ID`), duy trì `check-traceability.yml` chạy hàng tuần và tạo issue báo cáo tổng hợp tự động.
  3. *Tự động hóa Traceability & Báo cáo bằng GitHub API:* Viết script (chạy bằng GitHub Actions mỗi sáng thứ Hai) gọi GitHub GraphQL/REST API để **tự động sinh lại `Traceability.md`** và xuất báo cáo tiến độ (tổng số UC, % hoàn thành theo NEED, danh sách `blocked`) gửi về Slack/email cho PO.
  4. *Kết hợp Notion làm kho tài liệu:* Lưu BRD, SRS, biên bản họp CCB và tài liệu nghiệp vụ trên Notion để stakeholder không chuyên kỹ thuật dễ đọc và phản hồi.
- **Hướng 2 — Chuyển đổi công cụ khi quy mô vượt ngưỡng (Phương án B nếu có ngân sách):**
  - Khi số lượng yêu cầu vượt quá ~100–150 hoặc yêu cầu kiểm soát CCB/báo cáo quản trị khắt khe, chuyển mảng quản lý yêu cầu sang **Jira Cloud + Confluence** (tận dụng Custom Fields, Workflow Validators, JQL Filter Subscription, Dashboard cho PO) và tích hợp hai chiều với GitHub repo thông qua **GitHub for Jira** để giữ nguyên lợi thế liên kết commit/PR.

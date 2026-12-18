# Thiết lập lịch Bảo trì phòng ngừa và Bảo trì năng suất toàn diện (TPM)

> **Nhóm chuyên môn:** Sản xuất, Chất lượng, ISO & An toàn | **Kho độc lập:** `vbc-official/mfg-preventive-maintenance-tpm` | **Giấy phép:** MIT

Chuyển đổi từ bảo trì chữa cháy (chờ hỏng mới sửa) sang Bảo trì phòng ngừa (PM) và Bảo trì năng suất toàn diện (TPM), quản lý danh mục thiết bị trọng yếu, phụ tùng thay thế và chỉ số MTBF/MTTR.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thiết lập lịch Bảo trì phòng ngừa và Bảo trì năng suất toàn diện (TPM)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Nhà máy thường xuyên bị dừng máy đột xuất giữa chừng làm trễ tiến độ giao hàng và tốn chi phí sửa chữa khẩn cấp.
- Bộ phận Bảo trì quá tải vì suốt ngày chạy đi xử lý sự cố (Firefighting), không có thời gian bảo dưỡng định kỳ.
- Cần chuẩn hóa công việc bảo trì tự quản (Autonomous Maintenance) cho công nhân vận hành và kiểm soát tồn kho phụ tùng.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mfg-preventive-maintenance-tpm` để thực hiện: Thiết lập lịch Bảo trì phòng ngừa và Bảo trì năng suất toàn diện (TPM)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thiết lập lịch Bảo trì phòng ngừa và Bảo trì năng suất toàn diện (TPM)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thiết lập lịch Bảo trì phòng ngừa và Bảo trì năng suất toàn diện (TPM)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Hệ thống Bảo trì năng suất toàn diện (TPM - Total Productive Maintenance) với 8 trụ cột chuẩn JIPM, trọng tâm là Bảo trì tự quản (AM) và Bảo trì có kế hoạch (PM).
- Tiêu chuẩn ISO 55001 (Quản lý tài sản) và hướng dẫn bảo trì dựa trên độ tin cậy (RCM - Reliability-Centered Maintenance).
- Các chỉ số đo lường độ tin cậy thiết bị: MTBF (Mean Time Between Failures) và MTTR (Mean Time To Repair).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh mục máy móc thiết bị (Asset List)** | Mã máy, tên máy, năm sản xuất, công suất, tài liệu hướng dẫn bảo trì của nhà sản xuất (OEM Manual). |
| **Lịch sử hỏng hóc và sửa chữa** | Các sự cố máy đã xảy ra trong 6-12 tháng qua, linh kiện hay hỏng và thời gian dừng máy. |
| **Kế hoạch chạy máy của sản xuất** | Số ca làm việc/ngày và các khung giờ trống có thể dừng máy để bảo dưỡng định kỳ. |
| **Danh mục phụ tùng dự phòng** | Vòng bi, dây curoa, cảm biến, van, dầu mỡ bôi trơn hiện có trong kho và thời gian đặt mua. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Danh mục máy móc thiết bị (Asset List)": "<Mã máy, tên máy, năm sản xuất, công suất, tài li>",
  "Lịch sử hỏng hóc và sửa chữa": "<Các sự cố máy đã xảy ra trong 6-12 tháng qua, li>",
  "Kế hoạch chạy máy của sản xuất": "<Số ca làm việc/ngày và các khung giờ trống có th>",
  "Danh mục phụ tùng dự phòng": "<Vòng bi, dây curoa, cảm biến, van, dầu mỡ bôi tr>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân loại mức độ trọng yếu của thiết bị (ABC Criticality Ranking)
  - Đánh giá toàn bộ máy móc theo tiêu chí: Tác động đến an toàn/môi trường, Tác động đến chất lượng, Có máy dự phòng thay thế hay là máy nút thắt (Bottleneck).
  - Phân nhóm Máy loại A (Trọng yếu nhất - ưu tiên PM nghiêm ngặt), Máy loại B (Quan trọng) và Máy loại C (Có thể sửa khi hỏng).

### Bước 2: Xây dựng lịch Bảo trì phòng ngừa (PM Calendar) và Checklist chuẩn
  - Dựa trên khuyến cáo OEM và kinh nghiệm hỏng hóc thực tế, lập Checklist bảo dưỡng theo chu kỳ (Tuần, Tháng, Quý, Năm) cho từng dòng máy.
  - Phối hợp với bộ phận Kế hoạch sản xuất (PPIC) khóa lịch dừng máy bảo dưỡng trên lịch sản xuất tổng thể.

### Bước 3: Triển khai Bảo trì tự quản (Autonomous Maintenance - Jishu Hozen) cho công nhân
  - Xây dựng bảng kiểm tra 5-10 phút đầu ca (CIL: Cleaning - Inspection - Lubrication) ngay tại máy với hình ảnh trực quan (vị trí tra dầu, đồng hồ áp suất vùng xanh/đỏ).
  - Đào tạo công nhân vận hành cách nhận biết dấu hiệu bất thường (tiếng ồn lạ, rung động, nhiệt độ cao, rò rỉ) để báo bảo trì trước khi máy gãy/cháy.

### Bước 4: Chuẩn hóa kho phụ tùng thay thế (Spare Parts Management)
  - Lập danh mục phụ tùng trọng yếu (Critical Spare Parts) gắn với từng mã máy A/B, thiết lập mức tồn kho Min-Max dựa trên Lead Time mua hàng.
  - Quản lý xuất nhập phụ tùng gắn liền với Lệnh công việc bảo trì (Maintenance Work Order) để theo dõi chi phí bảo trì từng máy.

### Bước 5: Theo dõi chỉ số MTBF, MTTR và cải tiến độ tin cậy
  - Tính toán hàng tháng tỷ lệ hoàn thành kế hoạch PM (PM Compliance %), MTBF và MTTR cho các máy nhóm A.
  - Phân tích nguyên nhân gốc các sự cố lớn (Breakdown Analysis) để điều chỉnh chu kỳ PM hoặc cải tiến kết cấu máy.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- MTBF (Thời gian trung bình giữa các lần hỏng) = Tổng thời gian máy chạy thực tế / Số lần dừng hỏng ngoài kế hoạch (Càng cao càng tốt).
- MTTR (Thời gian trung bình để sửa chữa) = Tổng thời gian sửa chữa sự cố / Số lần hỏng (Càng thấp càng tốt).
- Tỷ lệ tuân thủ bảo trì phòng ngừa (PM Compliance %) = (Số phiếu PM hoàn thành đúng hạn / Tổng số phiếu PM theo kế hoạch) x 100% (Mục tiêu >= 90%).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Bộ phận Sản xuất liên tục từ chối giao máy cho Bảo trì vào ngày đến hạn vì lý do 'đang gấp đơn hàng', dẫn đến máy hỏng nặng hơn.
- [!] Checklist bảo trì chung chung kiểu 'kiểm tra động cơ' mà không ghi rõ thông số đạt/không đạt (ví dụ: nhiệt độ < 65 độ C, độ căng dây đai).
- [!] Không ghi lại lịch sử sửa chữa và thay phụ tùng vào lý lịch máy, khiến thợ mới không biết bệnh cũ của thiết bị.

### Checklist đầu ra bắt buộc
- [ ] Danh mục thiết bị phân loại mức độ trọng yếu ABC và Hồ sơ lý lịch máy (Equipment History Card).
- [ ] Kế hoạch Bảo trì phòng ngừa (PM Master Schedule) cả năm và Checklist bảo dưỡng chi tiết theo từng loại máy.
- [ ] Bảng kiểm tra Bảo trì tự quản hàng ngày (CIL Checklist) dán trực tiếp tại máy cho công nhân vận hành.
- [ ] Danh mục phụ tùng dự phòng tối thiểu (Min-Max Spare Parts) và Báo cáo KPI bảo trì (PM Compliance, MTBF, MTTR).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mfg-preventive-maintenance-tpm.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mfg-preventive-maintenance-tpm` (Windows) hoặc `~/.gemini/config/plugins/mfg-preventive-maintenance-tpm` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mfg-preventive-maintenance-tpm/` vào `.agents/skills/mfg-preventive-maintenance-tpm` hoặc `.claude/skills/mfg-preventive-maintenance-tpm`.

### Cấu trúc tệp trong Repository
```text
mfg-preventive-maintenance-tpm/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mfg-preventive-maintenance-tpm/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).

---
name: mfg-preventive-maintenance-tpm
description: >-
  Kích hoạt khi: Nhà máy thường xuyên bị dừng máy đột xuất giữa chừng làm trễ tiến độ giao hàng và tốn chi phí sửa chữa khẩn cấp. Chuyển đổi từ bảo trì chữa cháy (chờ hỏng mới sửa) sang Bảo trì phòng ngừa (PM) và Bảo trì năng suất toàn diện (TPM), quản lý danh mục thiết bị trọng yếu, phụ tùng thay thế và chỉ số MTBF/MTTR. Đầu ra: Danh mục thiết bị phân loại mức độ trọng yếu ABC và Hồ sơ lý lịch máy (Equipment History Card).
---

# Thiết lập lịch Bảo trì phòng ngừa và Bảo trì năng suất toàn diện (TPM)

> **Nhóm chuyên môn:** Sản xuất, Chất lượng, ISO & An toàn | **Repository:** `vbc-official/mfg-preventive-maintenance-tpm`

## 1. Khi nào kích hoạt
- Nhà máy thường xuyên bị dừng máy đột xuất giữa chừng làm trễ tiến độ giao hàng và tốn chi phí sửa chữa khẩn cấp.
- Bộ phận Bảo trì quá tải vì suốt ngày chạy đi xử lý sự cố (Firefighting), không có thời gian bảo dưỡng định kỳ.
- Cần chuẩn hóa công việc bảo trì tự quản (Autonomous Maintenance) cho công nhân vận hành và kiểm soát tồn kho phụ tùng.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Hệ thống Bảo trì năng suất toàn diện (TPM - Total Productive Maintenance) với 8 trụ cột chuẩn JIPM, trọng tâm là Bảo trì tự quản (AM) và Bảo trì có kế hoạch (PM).
- Tiêu chuẩn ISO 55001 (Quản lý tài sản) và hướng dẫn bảo trì dựa trên độ tin cậy (RCM - Reliability-Centered Maintenance).
- Các chỉ số đo lường độ tin cậy thiết bị: MTBF (Mean Time Between Failures) và MTTR (Mean Time To Repair).

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh mục máy móc thiết bị (Asset List)** | Mã máy, tên máy, năm sản xuất, công suất, tài liệu hướng dẫn bảo trì của nhà sản xuất (OEM Manual). |
| **Lịch sử hỏng hóc và sửa chữa** | Các sự cố máy đã xảy ra trong 6-12 tháng qua, linh kiện hay hỏng và thời gian dừng máy. |
| **Kế hoạch chạy máy của sản xuất** | Số ca làm việc/ngày và các khung giờ trống có thể dừng máy để bảo dưỡng định kỳ. |
| **Danh mục phụ tùng dự phòng** | Vòng bi, dây curoa, cảm biến, van, dầu mỡ bôi trơn hiện có trong kho và thời gian đặt mua. |

## 4. Quy trình thực hiện từng bước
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

## 5. Công thức & Quy tắc kiểm soát
- MTBF (Thời gian trung bình giữa các lần hỏng) = Tổng thời gian máy chạy thực tế / Số lần dừng hỏng ngoài kế hoạch (Càng cao càng tốt).
- MTTR (Thời gian trung bình để sửa chữa) = Tổng thời gian sửa chữa sự cố / Số lần hỏng (Càng thấp càng tốt).
- Tỷ lệ tuân thủ bảo trì phòng ngừa (PM Compliance %) = (Số phiếu PM hoàn thành đúng hạn / Tổng số phiếu PM theo kế hoạch) x 100% (Mục tiêu >= 90%).

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Bộ phận Sản xuất liên tục từ chối giao máy cho Bảo trì vào ngày đến hạn vì lý do 'đang gấp đơn hàng', dẫn đến máy hỏng nặng hơn.
- [!] Checklist bảo trì chung chung kiểu 'kiểm tra động cơ' mà không ghi rõ thông số đạt/không đạt (ví dụ: nhiệt độ < 65 độ C, độ căng dây đai).
- [!] Không ghi lại lịch sử sửa chữa và thay phụ tùng vào lý lịch máy, khiến thợ mới không biết bệnh cũ của thiết bị.

### Checklist đầu ra bắt buộc
- [ ] Danh mục thiết bị phân loại mức độ trọng yếu ABC và Hồ sơ lý lịch máy (Equipment History Card).
- [ ] Kế hoạch Bảo trì phòng ngừa (PM Master Schedule) cả năm và Checklist bảo dưỡng chi tiết theo từng loại máy.
- [ ] Bảng kiểm tra Bảo trì tự quản hàng ngày (CIL Checklist) dán trực tiếp tại máy cho công nhân vận hành.
- [ ] Danh mục phụ tùng dự phòng tối thiểu (Min-Max Spare Parts) và Báo cáo KPI bảo trì (PM Compliance, MTBF, MTTR).

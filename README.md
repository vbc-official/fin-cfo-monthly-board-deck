# Soạn Báo cáo tài chính quản trị hằng tháng trình Hội đồng quản trị

> **Nhóm chuyên môn:** Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn | **Kho độc lập:** `vbc-official/fin-cfo-monthly-board-deck` | **Giấy phép:** MIT

Tổng hợp và trình bày Báo cáo tài chính quản trị hằng tháng (Monthly CFO Board Pack / Management Reporting) cô đọng, trực quan, kết nối số liệu P&L, Dòng tiền, Vốn lưu động, KPI vận hành và Khuyến nghị hành động chiến lược cho Ban điều hành và HĐQT.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Soạn Báo cáo tài chính quản trị hằng tháng trình Hội đồng quản trị** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Kết thúc kỳ khóa sổ kế toán hằng tháng (thường vào ngày 5-10 tháng sau), CFO hoặc Kế toán trưởng cần báo cáo kết quả cho CEO và Hội đồng quản trị.
- Báo cáo hiện tại chỉ toàn bảng số liệu kế toán khô khan hàng chục trang khiến lãnh đạo không nắm được vấn đề cốt lõi và quyết định cần đưa ra.
- Doanh nghiệp có nhà đầu tư hoặc quỹ tham gia HĐQT và cần chuẩn hóa chuẩn báo cáo quản trị hàng tháng/hàng quý.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `fin-cfo-monthly-board-deck` để thực hiện: Soạn Báo cáo tài chính quản trị hằng tháng trình Hội đồng quản trị."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Soạn Báo cáo tài chính quản trị hằng tháng trình Hội đồng quản trị."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Soạn Báo cáo tài chính quản trị hằng tháng trình Hội đồng quản trị."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Thông lệ quản trị công ty (Corporate Governance) và chuẩn trình bày báo cáo điều hành của CFO (Executive Storytelling with Data).
- Chuẩn mực dữ liệu nhất quán từ Management P&L, 13-Week Cash Flow và Bảng cân đối kế toán quản trị.
- Nguyên tắc kim tự tháp (Minto Pyramid Principle): Đưa kết luận và quyết định cần xin phê duyệt lên đầu trước khi đi vào số liệu chi tiết.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Kết quả tài chính tháng (Actual)** | Management P&L (MTD & YTD), Số dư tiền mặt, Dòng tiền thực tế và Bảng cân đối tóm tắt. |
| **Số liệu Ngân sách & Kỳ trước** | Budget tháng, Forecast cập nhật (Latest Estimate) và số liệu cùng kỳ năm trước (YoY). |
| **KPI vận hành & Thương mại** | Đơn hàng mới, CAC/LTV, DSO/DIO/DPO, sản lượng, tỷ lệ chuyển đổi hoặc tiến độ dự án trọng điểm. |
| **Các vấn đề cần HĐQT quyết định** | Đề xuất điều chỉnh ngân sách, phê duyệt CapEx, hạn mức vay hoặc xử lý rủi ro phát sinh. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Kết quả tài chính tháng (Actual)": "<Management P&L (MTD & YTD), Số dư tiền mặt, Dòng>",
  "Số liệu Ngân sách & Kỳ trước": "<Budget tháng, Forecast cập nhật (Latest Estimate>",
  "KPI vận hành & Thương mại": "<Đơn hàng mới, CAC/LTV, DSO/DIO/DPO, sản lượng, t>",
  "Các vấn đề cần HĐQT quyết định": "<Đề xuất điều chỉnh ngân sách, phê duyệt CapEx, h>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xây dựng Trang Tóm tắt điều hành (Executive Summary - 1 trang)
  - Tóm tắt 3 điểm sáng (Wins), 3 điểm đáng lo ngại (Watchouts/Risks) và 3 quyết định cần HĐQT/CEO thông qua ngay trong kỳ họp.
  - Đính kèm Bảng thẻ điểm nhanh (KPI Scorecard) với màu sắc Xanh/Vàng/Đỏ cho Doanh thu, Lợi nhuận gộp, EBITDA, Tiền mặt cuối kỳ và Runway.

### Bước 2: Trình bày Kết quả kinh doanh (P&L) và Thác nước chênh lệch (Variance Bridge)
  - Hiển thị bảng P&L cô đọng (10-15 dòng cốt lõi) với các cột: Tháng hiện tại (Actual vs Budget vs MoM) và Lũy kế năm (YTD Actual vs YTD Budget vs YoY).
  - Dùng biểu đồ Thác nước (EBITDA Bridge / Profit Waterfall) giải thích trực quan nguyên nhân tăng/giảm lợi nhuận so với ngân sách.

### Bước 3: Báo cáo Tiền mặt, Vốn lưu động và Dự báo cuốn chiếu (Cash & Outlook)
  - Trình bày số dư tiền mặt hiện tại, dòng tiền thuần trong tháng, tiến độ thu nợ AR quá hạn và dự báo dòng tiền 13 tuần tới.
  - Cập nhật Dự báo cả năm (Full-Year Forecast = YTD Actual + Remaining Months Forecast) để HĐQT thấy rõ khả năng đạt kế hoạch năm.

### Bước 4: Phân tích hiệu suất theo Mảng kinh doanh / Đơn vị (Segment Deep-dive)
  - Đi sâu vào 1-2 mảng kinh doanh hoặc chi nhánh có biến động lớn nhất trong tháng (tốt vượt bậc hoặc sụt giảm mạnh).
  - Gắn số liệu tài chính với động lực vận hành thực tế (ví dụ: biên gộp giảm 2% do chi phí vận chuyển tăng hoặc thay đổi cơ cấu sản phẩm).

### Bước 5: Hoàn thiện Kế hoạch hành động (Action Tracker) và Rà soát trước cuộc họp
  - Cập nhật trạng thái các hành động đã cam kết từ cuộc họp tháng trước (Done / In Progress / Delayed) để giữ tính giải trình.
  - Kiểm tra chéo 100% tính nhất quán của con số giữa các slide và gửi tài liệu đọc trước (Pre-read) ít nhất 48 giờ trước cuộc họp HĐQT.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Cấu trúc chuẩn CFO Board Deck (10-12 slides): (1) Executive Summary -> (2) KPI Scorecard -> (3) P&L & Variance Bridge -> (4) Segment Performance -> (5) Cash Flow & 13W Forecast -> (6) Working Capital (AR/AP/Inventory) -> (7) Full-Year Outlook -> (8) Action Plan & Decisions Needed.
- Quy tắc 1 slide - 1 thông điệp: Tiêu đề slide phải nêu kết luận (Action Title), không đặt tiêu đề chung chung kiểu 'Báo cáo doanh thu'.
- Full-Year Latest Estimate (LE) = Lũy kế thực tế YTD + Dự báo cập nhật các tháng còn lại trong năm.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Dán nguyên bảng cân đối phát sinh 50 dòng cỡ chữ siêu nhỏ vào slide khiến thành viên HĐQT không thể đọc và mất tập trung.
- [!] Chỉ liệt kê số liệu quá khứ ('Doanh thu giảm 12%') mà không giải thích nguyên nhân gốc rễ và giải pháp khắc phục trong tháng tới.
- [!] Gửi báo cáo sát giờ họp (hoặc ngay tại phòng họp) khiến cuộc họp biến thành buổi đọc số liệu thay vì thảo luận quyết định chiến lược.

### Checklist đầu ra bắt buộc
- [ ] Bộ khung Slide CFO Monthly Board Deck (10-12 slides chuẩn mực, trực quan).
- [ ] Trang Executive Summary & KPI Scorecard 1 trang với trạng thái Xanh/Vàng/Đỏ.
- [ ] Biểu đồ Variance Bridge (Giải trình chênh lệch EBITDA/Doanh thu) và Dự báo cả năm (Full-Year LE).
- [ ] Bảng theo dõi Quyết định & Hành động (Decision & Action Tracker) giữa các kỳ họp.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/fin-cfo-monthly-board-deck.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\fin-cfo-monthly-board-deck` (Windows) hoặc `~/.gemini/config/plugins/fin-cfo-monthly-board-deck` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/fin-cfo-monthly-board-deck/` vào `.agents/skills/fin-cfo-monthly-board-deck` hoặc `.claude/skills/fin-cfo-monthly-board-deck`.

### Cấu trúc tệp trong Repository
```text
fin-cfo-monthly-board-deck/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/fin-cfo-monthly-board-deck/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).

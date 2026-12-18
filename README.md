# Soạn thảo Hồ sơ năng lực, Proposal và Báo giá B2B chuyên nghiệp

> **Nhóm chuyên môn:** Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng | **Kho độc lập:** `vbc-official/sls-b2b-proposal-quotation-builder` | **Giấy phép:** MIT

Hướng dẫn cấu trúc và soạn thảo Proposal giải pháp kèm Báo giá B2B thuyết phục, liên kết chặt chẽ với nỗi đau đã khai thác ở bước Discovery, trình bày phương án gói giá (Pricing Tiers) và điều khoản thương mại rõ ràng.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Soạn thảo Hồ sơ năng lực, Proposal và Báo giá B2B chuyên nghiệp** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khách hàng doanh nghiệp yêu cầu gửi Proposal giải pháp và báo giá chính thức sau buổi Discovery hoặc Demo.
- Tỷ lệ chuyển đổi sau khi gửi báo giá thấp do tài liệu chỉ là bảng Excel liệt kê đơn giá khô khan, thiếu bối cảnh giá trị và ROI.
- Cần chuẩn hóa mẫu Hồ sơ năng lực (Company Profile), Proposal và Báo giá để toàn đội Sales sử dụng thống nhất.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `sls-b2b-proposal-quotation-builder` để thực hiện: Soạn thảo Hồ sơ năng lực, Proposal và Báo giá B2B chuyên nghiệp."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Soạn thảo Hồ sơ năng lực, Proposal và Báo giá B2B chuyên nghiệp."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Soạn thảo Hồ sơ năng lực, Proposal và Báo giá B2B chuyên nghiệp."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Thương mại 36/2005/QH11 và Bộ luật Dân sự 91/2015/QH13 (quy định về chào hàng, thời hạn hiệu lực của đề nghị giao kết hợp đồng).
- Quy định về thuế GTGT, hóa đơn điện tử và điều khoản thanh toán hợp đồng kinh tế hiện hành.
- Cấu trúc Proposal lấy khách hàng làm trung tâm (Executive Summary -> Problem & Impact -> Proposed Solution -> ROI -> Pricing Options -> Timeline -> Terms).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Tóm tắt Discovery & MEDDIC** | Các nỗi đau cụ thể, mục tiêu định lượng (Metrics), tiêu chí đánh giá và tên người ra quyết định bên phía khách hàng. |
| **Phạm vi sản phẩm/dịch vụ (Scope of Work)** | Danh mục hạng mục triển khai, số lượng tài khoản/đơn vị, SLA hỗ trợ và các giới hạn không bao gồm (Out of Scope). |
| **Cấu trúc giá & Chính sách chiết khấu** | Đơn giá niêm yết, các gói lựa chọn (ví dụ: Standard/Pro/Enterprise), thuế VAT và thẩm quyền giảm giá được duyệt. |
| **Điều khoản thương mại & Tiến độ** | Lộ trình triển khai dự kiến, điều kiện nghiệm thu, lịch thanh toán (đặt cọc/tất toán) và thời hạn hiệu lực báo giá. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Tóm tắt Discovery & MEDDIC": "<Các nỗi đau cụ thể, mục tiêu định lượng (Metrics>",
  "Phạm vi sản phẩm/dịch vụ (Scope of Work)": "<Danh mục hạng mục triển khai, số lượng tài khoản>",
  "Cấu trúc giá & Chính sách chiết khấu": "<Đơn giá niêm yết, các gói lựa chọn (ví dụ: Stand>",
  "Điều khoản thương mại & Tiến độ": "<Lộ trình triển khai dự kiến, điều kiện nghiệm th>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Viết Tóm tắt điều hành (Executive Summary) hướng tới Người duyệt chi
  - Mở đầu bằng bối cảnh và 3 thách thức lớn nhất của chính khách hàng (sử dụng đúng ngôn từ khách hàng đã nói trong Discovery).
  - Nêu rõ mục tiêu kỳ vọng và giá trị kinh tế (ROI hoặc thời gian hoàn vốn) khi triển khai giải pháp.

### Bước 2: Thiết kế Phạm vi công việc (SOW) và Lộ trình triển khai
  - Trình bày giải pháp tương ứng trực tiếp với từng vấn đề của khách hàng, kèm minh họa quy trình hoặc kiến trúc triển khai.
  - Liệt kê rõ hạng mục bao gồm và không bao gồm (Out of Scope), phân chia trách nhiệm phối hợp giữa hai bên và mốc thời gian cụ thể.

### Bước 3: Xây dựng Bảng báo giá theo phương án lựa chọn (Good-Better-Best)
  - Thiết kế 2-3 gói phương án (ví dụ: Gói Cơ bản, Gói Tiêu chuẩn khuyến nghị, Gói Toàn diện) để khách hàng lựa chọn phương án phù hợp thay vì chỉ trả lời Có hoặc Không.
  - Tách bạch chi phí thiết lập ban đầu (One-time), chi phí duy trì định kỳ (Recurring) và ghi rõ đơn giá đã gồm hay chưa gồm VAT.

### Bước 4: Bổ sung Bằng chứng năng lực và Điều khoản thương mại
  - Chèn 1-2 Case Study tương đồng về ngành/quy mô kèm số liệu thực tế và chứng chỉ năng lực liên quan.
  - Quy định rõ thời hạn hiệu lực báo giá (thường 15-30 ngày), phương thức thanh toán, điều kiện bảo hành và bảo mật thông tin.

### Bước 5: Trình bày trực tiếp (Proposal Walkthrough) thay vì chỉ gửi file
  - Đặt lịch họp 20-30 phút để trình bày trực tiếp nội dung Proposal với khách hàng trước hoặc ngay khi gửi file PDF.
  - Thu thập phản hồi trực tiếp về phạm vi và ngân sách để điều chỉnh kịp thời nếu cần.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc 30/70 trong Proposal: 30% nội dung nói về bối cảnh, nỗi đau và mục tiêu của khách hàng; 70% còn lại là giải pháp, phương án giá và kế hoạch thực thi.
- Công thức neo giá (Price Anchoring): Luôn đặt gói cao cấp hoặc chi phí cơ hội của việc không hành động lên trước để làm nổi bật tính hợp lý của gói khuyến nghị.
- Thời hạn hiệu lực báo giá chuẩn: 15 ngày hoặc 30 ngày kể từ ngày phát hành để tạo động lực ra quyết định và kiểm soát biến động chi phí.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Gửi file báo giá qua email/Zalo rồi im lặng chờ khách tự đọc, khiến khách hàng chỉ lướt thẳng xuống dòng tổng tiền cuối cùng mà không hiểu giá trị.
- [!] Không ghi rõ phần việc 'Không bao gồm' (Out of Scope), dẫn đến tranh chấp phát sinh phạm vi miễn phí khi triển khai thực tế.
- [!] Gửi báo giá chung chung không có tên khách hàng, còn sót tên công ty khác do sao chép mẫu cũ.

### Checklist đầu ra bắt buộc
- [ ] Bộ Proposal hoàn chỉnh (PDF) gồm Executive Summary, SOW, Lộ trình, Case Study và Điều khoản thương mại.
- [ ] Bảng báo giá chi tiết có tách bạch VAT, phí một lần/định kỳ và các gói lựa chọn (Good-Better-Best).
- [ ] Bảng tính ROI hoặc bài toán hoàn vốn đi kèm thuyết phục Economic Buyer.
- [ ] Checklist rà soát lỗi chính tả, tên khách hàng, công thức tính tổng tiền và thời hạn hiệu lực trước khi gửi.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/sls-b2b-proposal-quotation-builder.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\sls-b2b-proposal-quotation-builder` (Windows) hoặc `~/.gemini/config/plugins/sls-b2b-proposal-quotation-builder` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/sls-b2b-proposal-quotation-builder/` vào `.agents/skills/sls-b2b-proposal-quotation-builder` hoặc `.claude/skills/sls-b2b-proposal-quotation-builder`.

### Cấu trúc tệp trong Repository
```text
sls-b2b-proposal-quotation-builder/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/sls-b2b-proposal-quotation-builder/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).

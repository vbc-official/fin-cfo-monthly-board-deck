#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "250",
  "slug": "fin-cfo-monthly-board-deck",
  "title": "Soạn Báo cáo tài chính quản trị hằng tháng trình Hội đồng quản trị",
  "description": "Tổng hợp và trình bày Báo cáo tài chính quản trị hằng tháng (Monthly CFO Board Pack / Management Reporting) cô đọng, trực quan, kết nối số liệu P&L, Dòng tiền, Vốn lưu động, KPI vận hành và Khuyến nghị hành động chiến lược cho Ban điều hành và HĐQT.",
  "category": "Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Kết quả tài chính tháng (Actual)",
      "detail": "Management P&L (MTD & YTD), Số dư tiền mặt, Dòng tiền thực tế và Bảng cân đối tóm tắt."
    },
    {
      "field": "Số liệu Ngân sách & Kỳ trước",
      "detail": "Budget tháng, Forecast cập nhật (Latest Estimate) và số liệu cùng kỳ năm trước (YoY)."
    },
    {
      "field": "KPI vận hành & Thương mại",
      "detail": "Đơn hàng mới, CAC/LTV, DSO/DIO/DPO, sản lượng, tỷ lệ chuyển đổi hoặc tiến độ dự án trọng điểm."
    },
    {
      "field": "Các vấn đề cần HĐQT quyết định",
      "detail": "Đề xuất điều chỉnh ngân sách, phê duyệt CapEx, hạn mức vay hoặc xử lý rủi ro phát sinh."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xây dựng Trang Tóm tắt điều hành (Executive Summary - 1 trang)",
      "actions": [
        "Tóm tắt 3 điểm sáng (Wins), 3 điểm đáng lo ngại (Watchouts/Risks) và 3 quyết định cần HĐQT/CEO thông qua ngay trong kỳ họp.",
        "Đính kèm Bảng thẻ điểm nhanh (KPI Scorecard) với màu sắc Xanh/Vàng/Đỏ cho Doanh thu, Lợi nhuận gộp, EBITDA, Tiền mặt cuối kỳ và Runway."
      ]
    },
    {
      "stepTitle": "Trình bày Kết quả kinh doanh (P&L) và Thác nước chênh lệch (Variance Bridge)",
      "actions": [
        "Hiển thị bảng P&L cô đọng (10-15 dòng cốt lõi) với các cột: Tháng hiện tại (Actual vs Budget vs MoM) và Lũy kế năm (YTD Actual vs YTD Budget vs YoY).",
        "Dùng biểu đồ Thác nước (EBITDA Bridge / Profit Waterfall) giải thích trực quan nguyên nhân tăng/giảm lợi nhuận so với ngân sách."
      ]
    },
    {
      "stepTitle": "Báo cáo Tiền mặt, Vốn lưu động và Dự báo cuốn chiếu (Cash & Outlook)",
      "actions": [
        "Trình bày số dư tiền mặt hiện tại, dòng tiền thuần trong tháng, tiến độ thu nợ AR quá hạn và dự báo dòng tiền 13 tuần tới.",
        "Cập nhật Dự báo cả năm (Full-Year Forecast = YTD Actual + Remaining Months Forecast) để HĐQT thấy rõ khả năng đạt kế hoạch năm."
      ]
    },
    {
      "stepTitle": "Phân tích hiệu suất theo Mảng kinh doanh / Đơn vị (Segment Deep-dive)",
      "actions": [
        "Đi sâu vào 1-2 mảng kinh doanh hoặc chi nhánh có biến động lớn nhất trong tháng (tốt vượt bậc hoặc sụt giảm mạnh).",
        "Gắn số liệu tài chính với động lực vận hành thực tế (ví dụ: biên gộp giảm 2% do chi phí vận chuyển tăng hoặc thay đổi cơ cấu sản phẩm)."
      ]
    },
    {
      "stepTitle": "Hoàn thiện Kế hoạch hành động (Action Tracker) và Rà soát trước cuộc họp",
      "actions": [
        "Cập nhật trạng thái các hành động đã cam kết từ cuộc họp tháng trước (Done / In Progress / Delayed) để giữ tính giải trình.",
        "Kiểm tra chéo 100% tính nhất quán của con số giữa các slide và gửi tài liệu đọc trước (Pre-read) ít nhất 48 giờ trước cuộc họp HĐQT."
      ]
    }
  ],
  "rules": [
    "Cấu trúc chuẩn CFO Board Deck (10-12 slides): (1) Executive Summary -> (2) KPI Scorecard -> (3) P&L & Variance Bridge -> (4) Segment Performance -> (5) Cash Flow & 13W Forecast -> (6) Working Capital (AR/AP/Inventory) -> (7) Full-Year Outlook -> (8) Action Plan & Decisions Needed.",
    "Quy tắc 1 slide - 1 thông điệp: Tiêu đề slide phải nêu kết luận (Action Title), không đặt tiêu đề chung chung kiểu 'Báo cáo doanh thu'.",
    "Full-Year Latest Estimate (LE) = Lũy kế thực tế YTD + Dự báo cập nhật các tháng còn lại trong năm."
  ],
  "pitfalls": [
    "Dán nguyên bảng cân đối phát sinh 50 dòng cỡ chữ siêu nhỏ vào slide khiến thành viên HĐQT không thể đọc và mất tập trung.",
    "Chỉ liệt kê số liệu quá khứ ('Doanh thu giảm 12%') mà không giải thích nguyên nhân gốc rễ và giải pháp khắc phục trong tháng tới.",
    "Gửi báo cáo sát giờ họp (hoặc ngay tại phòng họp) khiến cuộc họp biến thành buổi đọc số liệu thay vì thảo luận quyết định chiến lược."
  ],
  "checklist": [
    "Bộ khung Slide CFO Monthly Board Deck (10-12 slides chuẩn mực, trực quan).",
    "Trang Executive Summary & KPI Scorecard 1 trang với trạng thái Xanh/Vàng/Đỏ.",
    "Biểu đồ Variance Bridge (Giải trình chênh lệch EBITDA/Doanh thu) và Dự báo cả năm (Full-Year LE).",
    "Bảng theo dõi Quyết định & Hành động (Decision & Action Tracker) giữa các kỳ họp."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };

#!/usr/bin/env python3
"""Python runner and input validator for fin-cfo-monthly-board-deck."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())

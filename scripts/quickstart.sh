#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="250"
SKILL_SLUG="fin-cfo-monthly-board-deck"
REPO_URL="https://github.com/vbc-official/fin-cfo-monthly-board-deck.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Kết quả tài chính tháng (Actual)" "Management P&L (MTD & YTD), Số dư tiền mặt, Dòng tiền thực tế và Bảng cân đối tóm tắt."
  printf '  - %s: %s\n' "Số liệu Ngân sách & Kỳ trước" "Budget tháng, Forecast cập nhật (Latest Estimate) và số liệu cùng kỳ năm trước (YoY)."
  printf '  - %s: %s\n' "KPI vận hành & Thương mại" "Đơn hàng mới, CAC/LTV, DSO/DIO/DPO, sản lượng, tỷ lệ chuyển đổi hoặc tiến độ dự án trọng điểm."
  printf '  - %s: %s\n' "Các vấn đề cần HĐQT quyết định" "Đề xuất điều chỉnh ngân sách, phê duyệt CapEx, hạn mức vay hoặc xử lý rủi ro phát sinh."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ khung Slide CFO Monthly Board Deck (10-12 slides chuẩn mực, trực quan)."
  printf '%s\n' "2. [ ] Trang Executive Summary & KPI Scorecard 1 trang với trạng thái Xanh/Vàng/Đỏ."
  printf '%s\n' "3. [ ] Biểu đồ Variance Bridge (Giải trình chênh lệch EBITDA/Doanh thu) và Dự báo cả năm (Full-Year LE)."
  printf '%s\n' "4. [ ] Bảng theo dõi Quyết định & Hành động (Decision & Action Tracker) giữa các kỳ họp."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac

#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="285"
SKILL_SLUG="mfg-preventive-maintenance-tpm"
REPO_URL="https://github.com/vbc-official/mfg-preventive-maintenance-tpm.git"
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
  printf '  - %s: %s\n' "Danh mục máy móc thiết bị (Asset List)" "Mã máy, tên máy, năm sản xuất, công suất, tài liệu hướng dẫn bảo trì của nhà sản xuất (OEM Manual)."
  printf '  - %s: %s\n' "Lịch sử hỏng hóc và sửa chữa" "Các sự cố máy đã xảy ra trong 6-12 tháng qua, linh kiện hay hỏng và thời gian dừng máy."
  printf '  - %s: %s\n' "Kế hoạch chạy máy của sản xuất" "Số ca làm việc/ngày và các khung giờ trống có thể dừng máy để bảo dưỡng định kỳ."
  printf '  - %s: %s\n' "Danh mục phụ tùng dự phòng" "Vòng bi, dây curoa, cảm biến, van, dầu mỡ bôi trơn hiện có trong kho và thời gian đặt mua."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Danh mục thiết bị phân loại mức độ trọng yếu ABC và Hồ sơ lý lịch máy (Equipment History Card)."
  printf '%s\n' "2. [ ] Kế hoạch Bảo trì phòng ngừa (PM Master Schedule) cả năm và Checklist bảo dưỡng chi tiết theo từng loại máy."
  printf '%s\n' "3. [ ] Bảng kiểm tra Bảo trì tự quản hàng ngày (CIL Checklist) dán trực tiếp tại máy cho công nhân vận hành."
  printf '%s\n' "4. [ ] Danh mục phụ tùng dự phòng tối thiểu (Min-Max Spare Parts) và Báo cáo KPI bảo trì (PM Compliance, MTBF, MTTR)."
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

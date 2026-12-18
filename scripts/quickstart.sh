#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="179"
SKILL_SLUG="sls-b2b-proposal-quotation-builder"
REPO_URL="https://github.com/vbc-official/sls-b2b-proposal-quotation-builder.git"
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
  printf '  - %s: %s\n' "Tóm tắt Discovery & MEDDIC" "Các nỗi đau cụ thể, mục tiêu định lượng (Metrics), tiêu chí đánh giá và tên người ra quyết định bên phía khách hàng."
  printf '  - %s: %s\n' "Phạm vi sản phẩm/dịch vụ (Scope of Work)" "Danh mục hạng mục triển khai, số lượng tài khoản/đơn vị, SLA hỗ trợ và các giới hạn không bao gồm (Out of Scope)."
  printf '  - %s: %s\n' "Cấu trúc giá & Chính sách chiết khấu" "Đơn giá niêm yết, các gói lựa chọn (ví dụ: Standard/Pro/Enterprise), thuế VAT và thẩm quyền giảm giá được duyệt."
  printf '  - %s: %s\n' "Điều khoản thương mại & Tiến độ" "Lộ trình triển khai dự kiến, điều kiện nghiệm thu, lịch thanh toán (đặt cọc/tất toán) và thời hạn hiệu lực báo giá."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ Proposal hoàn chỉnh (PDF) gồm Executive Summary, SOW, Lộ trình, Case Study và Điều khoản thương mại."
  printf '%s\n' "2. [ ] Bảng báo giá chi tiết có tách bạch VAT, phí một lần/định kỳ và các gói lựa chọn (Good-Better-Best)."
  printf '%s\n' "3. [ ] Bảng tính ROI hoặc bài toán hoàn vốn đi kèm thuyết phục Economic Buyer."
  printf '%s\n' "4. [ ] Checklist rà soát lỗi chính tả, tên khách hàng, công thức tính tổng tiền và thời hạn hiệu lực trước khi gửi."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Viết Tóm tắt điều hành (Executive Summary) hướng tới Người duyệt chi"
  printf '   - %s\n' "Mở đầu bằng bối cảnh và 3 thách thức lớn nhất của chính khách hàng (sử dụng đúng ngôn từ khách hàng đã nói trong Discovery)."
  printf '   - %s\n' "Nêu rõ mục tiêu kỳ vọng và giá trị kinh tế (ROI hoặc thời gian hoàn vốn) khi triển khai giải pháp."
  printf '%s\n' "2. Thiết kế Phạm vi công việc (SOW) và Lộ trình triển khai"
  printf '   - %s\n' "Trình bày giải pháp tương ứng trực tiếp với từng vấn đề của khách hàng, kèm minh họa quy trình hoặc kiến trúc triển khai."
  printf '   - %s\n' "Liệt kê rõ hạng mục bao gồm và không bao gồm (Out of Scope), phân chia trách nhiệm phối hợp giữa hai bên và mốc thời gian cụ thể."
  printf '%s\n' "3. Xây dựng Bảng báo giá theo phương án lựa chọn (Good-Better-Best)"
  printf '   - %s\n' "Thiết kế 2-3 gói phương án (ví dụ: Gói Cơ bản, Gói Tiêu chuẩn khuyến nghị, Gói Toàn diện) để khách hàng lựa chọn phương án phù hợp thay vì chỉ trả lời Có hoặc Không."
  printf '   - %s\n' "Tách bạch chi phí thiết lập ban đầu (One-time), chi phí duy trì định kỳ (Recurring) và ghi rõ đơn giá đã gồm hay chưa gồm VAT."
  printf '%s\n' "4. Bổ sung Bằng chứng năng lực và Điều khoản thương mại"
  printf '   - %s\n' "Chèn 1-2 Case Study tương đồng về ngành/quy mô kèm số liệu thực tế và chứng chỉ năng lực liên quan."
  printf '   - %s\n' "Quy định rõ thời hạn hiệu lực báo giá (thường 15-30 ngày), phương thức thanh toán, điều kiện bảo hành và bảo mật thông tin."
  printf '%s\n' "5. Trình bày trực tiếp (Proposal Walkthrough) thay vì chỉ gửi file"
  printf '   - %s\n' "Đặt lịch họp 20-30 phút để trình bày trực tiếp nội dung Proposal với khách hàng trước hoặc ngay khi gửi file PDF."
  printf '   - %s\n' "Thu thập phản hồi trực tiếp về phạm vi và ngân sách để điều chỉnh kịp thời nếu cần."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc 30/70 trong Proposal: 30% nội dung nói về bối cảnh, nỗi đau và mục tiêu của khách hàng; 70% còn lại là giải pháp, phương án giá và kế hoạch thực thi."
  printf '  * %s\n' "Công thức neo giá (Price Anchoring): Luôn đặt gói cao cấp hoặc chi phí cơ hội của việc không hành động lên trước để làm nổi bật tính hợp lý của gói khuyến nghị."
  printf '  * %s\n' "Thời hạn hiệu lực báo giá chuẩn: 15 ngày hoặc 30 ngày kể từ ngày phát hành để tạo động lực ra quyết định và kiểm soát biến động chi phí."
    ;;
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

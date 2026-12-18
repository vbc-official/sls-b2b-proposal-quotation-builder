#!/usr/bin/env python3
"""Python runner and input validator for sls-b2b-proposal-quotation-builder."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "179",
  "slug": "sls-b2b-proposal-quotation-builder",
  "title": "Soạn thảo Hồ sơ năng lực, Proposal và Báo giá B2B chuyên nghiệp",
  "description": "Hướng dẫn cấu trúc và soạn thảo Proposal giải pháp kèm Báo giá B2B thuyết phục, liên kết chặt chẽ với nỗi đau đã khai thác ở bước Discovery, trình bày phương án gói giá (Pricing Tiers) và điều khoản thương mại rõ ràng.",
  "category": "Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Tóm tắt Discovery & MEDDIC",
      "detail": "Các nỗi đau cụ thể, mục tiêu định lượng (Metrics), tiêu chí đánh giá và tên người ra quyết định bên phía khách hàng."
    },
    {
      "field": "Phạm vi sản phẩm/dịch vụ (Scope of Work)",
      "detail": "Danh mục hạng mục triển khai, số lượng tài khoản/đơn vị, SLA hỗ trợ và các giới hạn không bao gồm (Out of Scope)."
    },
    {
      "field": "Cấu trúc giá & Chính sách chiết khấu",
      "detail": "Đơn giá niêm yết, các gói lựa chọn (ví dụ: Standard/Pro/Enterprise), thuế VAT và thẩm quyền giảm giá được duyệt."
    },
    {
      "field": "Điều khoản thương mại & Tiến độ",
      "detail": "Lộ trình triển khai dự kiến, điều kiện nghiệm thu, lịch thanh toán (đặt cọc/tất toán) và thời hạn hiệu lực báo giá."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Viết Tóm tắt điều hành (Executive Summary) hướng tới Người duyệt chi",
      "actions": [
        "Mở đầu bằng bối cảnh và 3 thách thức lớn nhất của chính khách hàng (sử dụng đúng ngôn từ khách hàng đã nói trong Discovery).",
        "Nêu rõ mục tiêu kỳ vọng và giá trị kinh tế (ROI hoặc thời gian hoàn vốn) khi triển khai giải pháp."
      ]
    },
    {
      "stepTitle": "Thiết kế Phạm vi công việc (SOW) và Lộ trình triển khai",
      "actions": [
        "Trình bày giải pháp tương ứng trực tiếp với từng vấn đề của khách hàng, kèm minh họa quy trình hoặc kiến trúc triển khai.",
        "Liệt kê rõ hạng mục bao gồm và không bao gồm (Out of Scope), phân chia trách nhiệm phối hợp giữa hai bên và mốc thời gian cụ thể."
      ]
    },
    {
      "stepTitle": "Xây dựng Bảng báo giá theo phương án lựa chọn (Good-Better-Best)",
      "actions": [
        "Thiết kế 2-3 gói phương án (ví dụ: Gói Cơ bản, Gói Tiêu chuẩn khuyến nghị, Gói Toàn diện) để khách hàng lựa chọn phương án phù hợp thay vì chỉ trả lời Có hoặc Không.",
        "Tách bạch chi phí thiết lập ban đầu (One-time), chi phí duy trì định kỳ (Recurring) và ghi rõ đơn giá đã gồm hay chưa gồm VAT."
      ]
    },
    {
      "stepTitle": "Bổ sung Bằng chứng năng lực và Điều khoản thương mại",
      "actions": [
        "Chèn 1-2 Case Study tương đồng về ngành/quy mô kèm số liệu thực tế và chứng chỉ năng lực liên quan.",
        "Quy định rõ thời hạn hiệu lực báo giá (thường 15-30 ngày), phương thức thanh toán, điều kiện bảo hành và bảo mật thông tin."
      ]
    },
    {
      "stepTitle": "Trình bày trực tiếp (Proposal Walkthrough) thay vì chỉ gửi file",
      "actions": [
        "Đặt lịch họp 20-30 phút để trình bày trực tiếp nội dung Proposal với khách hàng trước hoặc ngay khi gửi file PDF.",
        "Thu thập phản hồi trực tiếp về phạm vi và ngân sách để điều chỉnh kịp thời nếu cần."
      ]
    }
  ],
  "rules": [
    "Quy tắc 30/70 trong Proposal: 30% nội dung nói về bối cảnh, nỗi đau và mục tiêu của khách hàng; 70% còn lại là giải pháp, phương án giá và kế hoạch thực thi.",
    "Công thức neo giá (Price Anchoring): Luôn đặt gói cao cấp hoặc chi phí cơ hội của việc không hành động lên trước để làm nổi bật tính hợp lý của gói khuyến nghị.",
    "Thời hạn hiệu lực báo giá chuẩn: 15 ngày hoặc 30 ngày kể từ ngày phát hành để tạo động lực ra quyết định và kiểm soát biến động chi phí."
  ],
  "pitfalls": [
    "Gửi file báo giá qua email/Zalo rồi im lặng chờ khách tự đọc, khiến khách hàng chỉ lướt thẳng xuống dòng tổng tiền cuối cùng mà không hiểu giá trị.",
    "Không ghi rõ phần việc 'Không bao gồm' (Out of Scope), dẫn đến tranh chấp phát sinh phạm vi miễn phí khi triển khai thực tế.",
    "Gửi báo giá chung chung không có tên khách hàng, còn sót tên công ty khác do sao chép mẫu cũ."
  ],
  "checklist": [
    "Bộ Proposal hoàn chỉnh (PDF) gồm Executive Summary, SOW, Lộ trình, Case Study và Điều khoản thương mại.",
    "Bảng báo giá chi tiết có tách bạch VAT, phí một lần/định kỳ và các gói lựa chọn (Good-Better-Best).",
    "Bảng tính ROI hoặc bài toán hoàn vốn đi kèm thuyết phục Economic Buyer.",
    "Checklist rà soát lỗi chính tả, tên khách hàng, công thức tính tổng tiền và thời hạn hiệu lực trước khi gửi."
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

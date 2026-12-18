import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}

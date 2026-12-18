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
  "id": "285",
  "slug": "mfg-preventive-maintenance-tpm",
  "title": "Thiết lập lịch Bảo trì phòng ngừa và Bảo trì năng suất toàn diện (TPM)",
  "description": "Chuyển đổi từ bảo trì chữa cháy (chờ hỏng mới sửa) sang Bảo trì phòng ngừa (PM) và Bảo trì năng suất toàn diện (TPM), quản lý danh mục thiết bị trọng yếu, phụ tùng thay thế và chỉ số MTBF/MTTR.",
  "category": "Sản xuất, Chất lượng, ISO & An toàn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Danh mục máy móc thiết bị (Asset List)",
      "detail": "Mã máy, tên máy, năm sản xuất, công suất, tài liệu hướng dẫn bảo trì của nhà sản xuất (OEM Manual)."
    },
    {
      "field": "Lịch sử hỏng hóc và sửa chữa",
      "detail": "Các sự cố máy đã xảy ra trong 6-12 tháng qua, linh kiện hay hỏng và thời gian dừng máy."
    },
    {
      "field": "Kế hoạch chạy máy của sản xuất",
      "detail": "Số ca làm việc/ngày và các khung giờ trống có thể dừng máy để bảo dưỡng định kỳ."
    },
    {
      "field": "Danh mục phụ tùng dự phòng",
      "detail": "Vòng bi, dây curoa, cảm biến, van, dầu mỡ bôi trơn hiện có trong kho và thời gian đặt mua."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân loại mức độ trọng yếu của thiết bị (ABC Criticality Ranking)",
      "actions": [
        "Đánh giá toàn bộ máy móc theo tiêu chí: Tác động đến an toàn/môi trường, Tác động đến chất lượng, Có máy dự phòng thay thế hay là máy nút thắt (Bottleneck).",
        "Phân nhóm Máy loại A (Trọng yếu nhất - ưu tiên PM nghiêm ngặt), Máy loại B (Quan trọng) và Máy loại C (Có thể sửa khi hỏng)."
      ]
    },
    {
      "stepTitle": "Xây dựng lịch Bảo trì phòng ngừa (PM Calendar) và Checklist chuẩn",
      "actions": [
        "Dựa trên khuyến cáo OEM và kinh nghiệm hỏng hóc thực tế, lập Checklist bảo dưỡng theo chu kỳ (Tuần, Tháng, Quý, Năm) cho từng dòng máy.",
        "Phối hợp với bộ phận Kế hoạch sản xuất (PPIC) khóa lịch dừng máy bảo dưỡng trên lịch sản xuất tổng thể."
      ]
    },
    {
      "stepTitle": "Triển khai Bảo trì tự quản (Autonomous Maintenance - Jishu Hozen) cho công nhân",
      "actions": [
        "Xây dựng bảng kiểm tra 5-10 phút đầu ca (CIL: Cleaning - Inspection - Lubrication) ngay tại máy với hình ảnh trực quan (vị trí tra dầu, đồng hồ áp suất vùng xanh/đỏ).",
        "Đào tạo công nhân vận hành cách nhận biết dấu hiệu bất thường (tiếng ồn lạ, rung động, nhiệt độ cao, rò rỉ) để báo bảo trì trước khi máy gãy/cháy."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa kho phụ tùng thay thế (Spare Parts Management)",
      "actions": [
        "Lập danh mục phụ tùng trọng yếu (Critical Spare Parts) gắn với từng mã máy A/B, thiết lập mức tồn kho Min-Max dựa trên Lead Time mua hàng.",
        "Quản lý xuất nhập phụ tùng gắn liền với Lệnh công việc bảo trì (Maintenance Work Order) để theo dõi chi phí bảo trì từng máy."
      ]
    },
    {
      "stepTitle": "Theo dõi chỉ số MTBF, MTTR và cải tiến độ tin cậy",
      "actions": [
        "Tính toán hàng tháng tỷ lệ hoàn thành kế hoạch PM (PM Compliance %), MTBF và MTTR cho các máy nhóm A.",
        "Phân tích nguyên nhân gốc các sự cố lớn (Breakdown Analysis) để điều chỉnh chu kỳ PM hoặc cải tiến kết cấu máy."
      ]
    }
  ],
  "rules": [
    "MTBF (Thời gian trung bình giữa các lần hỏng) = Tổng thời gian máy chạy thực tế / Số lần dừng hỏng ngoài kế hoạch (Càng cao càng tốt).",
    "MTTR (Thời gian trung bình để sửa chữa) = Tổng thời gian sửa chữa sự cố / Số lần hỏng (Càng thấp càng tốt).",
    "Tỷ lệ tuân thủ bảo trì phòng ngừa (PM Compliance %) = (Số phiếu PM hoàn thành đúng hạn / Tổng số phiếu PM theo kế hoạch) x 100% (Mục tiêu >= 90%)."
  ],
  "pitfalls": [
    "Bộ phận Sản xuất liên tục từ chối giao máy cho Bảo trì vào ngày đến hạn vì lý do 'đang gấp đơn hàng', dẫn đến máy hỏng nặng hơn.",
    "Checklist bảo trì chung chung kiểu 'kiểm tra động cơ' mà không ghi rõ thông số đạt/không đạt (ví dụ: nhiệt độ < 65 độ C, độ căng dây đai).",
    "Không ghi lại lịch sử sửa chữa và thay phụ tùng vào lý lịch máy, khiến thợ mới không biết bệnh cũ của thiết bị."
  ],
  "checklist": [
    "Danh mục thiết bị phân loại mức độ trọng yếu ABC và Hồ sơ lý lịch máy (Equipment History Card).",
    "Kế hoạch Bảo trì phòng ngừa (PM Master Schedule) cả năm và Checklist bảo dưỡng chi tiết theo từng loại máy.",
    "Bảng kiểm tra Bảo trì tự quản hàng ngày (CIL Checklist) dán trực tiếp tại máy cho công nhân vận hành.",
    "Danh mục phụ tùng dự phòng tối thiểu (Min-Max Spare Parts) và Báo cáo KPI bảo trì (PM Compliance, MTBF, MTTR)."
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

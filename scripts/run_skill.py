#!/usr/bin/env python3
"""Python runner and input validator for mfg-preventive-maintenance-tpm."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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

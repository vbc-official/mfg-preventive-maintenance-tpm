<#
.SYNOPSIS
PowerShell runner for standalone skill repository mfg-preventive-maintenance-tpm.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mfg-preventive-maintenance-tpm'
)

$ErrorActionPreference = 'Stop'
$SkillId = '285'
$SkillSlug = 'mfg-preventive-maintenance-tpm'
$RepoUrl = 'https://github.com/vbc-official/mfg-preventive-maintenance-tpm.git'

$RequiredInputs = @(
    @{ Field = 'Danh mục máy móc thiết bị (Asset List)'; Detail = 'Mã máy, tên máy, năm sản xuất, công suất, tài liệu hướng dẫn bảo trì của nhà sản xuất (OEM Manual).' },
    @{ Field = 'Lịch sử hỏng hóc và sửa chữa'; Detail = 'Các sự cố máy đã xảy ra trong 6-12 tháng qua, linh kiện hay hỏng và thời gian dừng máy.' },
    @{ Field = 'Kế hoạch chạy máy của sản xuất'; Detail = 'Số ca làm việc/ngày và các khung giờ trống có thể dừng máy để bảo dưỡng định kỳ.' },
    @{ Field = 'Danh mục phụ tùng dự phòng'; Detail = 'Vòng bi, dây curoa, cảm biến, van, dầu mỡ bôi trơn hiện có trong kho và thời gian đặt mua.' }
)
$Checklist = @(
    'Danh mục thiết bị phân loại mức độ trọng yếu ABC và Hồ sơ lý lịch máy (Equipment History Card).',
    'Kế hoạch Bảo trì phòng ngừa (PM Master Schedule) cả năm và Checklist bảo dưỡng chi tiết theo từng loại máy.',
    'Bảng kiểm tra Bảo trì tự quản hàng ngày (CIL Checklist) dán trực tiếp tại máy cho công nhân vận hành.',
    'Danh mục phụ tùng dự phòng tối thiểu (Min-Max Spare Parts) và Báo cáo KPI bảo trì (PM Compliance, MTBF, MTTR).'
)

$WorkflowSteps = @(
    @{ Step = 'Phân loại mức độ trọng yếu của thiết bị (ABC Criticality Ranking)'; Actions = @('Đánh giá toàn bộ máy móc theo tiêu chí: Tác động đến an toàn/môi trường, Tác động đến chất lượng, Có máy dự phòng thay thế hay là máy nút thắt (Bottleneck).', 'Phân nhóm Máy loại A (Trọng yếu nhất - ưu tiên PM nghiêm ngặt), Máy loại B (Quan trọng) và Máy loại C (Có thể sửa khi hỏng).') },
    @{ Step = 'Xây dựng lịch Bảo trì phòng ngừa (PM Calendar) và Checklist chuẩn'; Actions = @('Dựa trên khuyến cáo OEM và kinh nghiệm hỏng hóc thực tế, lập Checklist bảo dưỡng theo chu kỳ (Tuần, Tháng, Quý, Năm) cho từng dòng máy.', 'Phối hợp với bộ phận Kế hoạch sản xuất (PPIC) khóa lịch dừng máy bảo dưỡng trên lịch sản xuất tổng thể.') },
    @{ Step = 'Triển khai Bảo trì tự quản (Autonomous Maintenance - Jishu Hozen) cho công nhân'; Actions = @('Xây dựng bảng kiểm tra 5-10 phút đầu ca (CIL: Cleaning - Inspection - Lubrication) ngay tại máy với hình ảnh trực quan (vị trí tra dầu, đồng hồ áp suất vùng xanh/đỏ).', 'Đào tạo công nhân vận hành cách nhận biết dấu hiệu bất thường (tiếng ồn lạ, rung động, nhiệt độ cao, rò rỉ) để báo bảo trì trước khi máy gãy/cháy.') },
    @{ Step = 'Chuẩn hóa kho phụ tùng thay thế (Spare Parts Management)'; Actions = @('Lập danh mục phụ tùng trọng yếu (Critical Spare Parts) gắn với từng mã máy A/B, thiết lập mức tồn kho Min-Max dựa trên Lead Time mua hàng.', 'Quản lý xuất nhập phụ tùng gắn liền với Lệnh công việc bảo trì (Maintenance Work Order) để theo dõi chi phí bảo trì từng máy.') },
    @{ Step = 'Theo dõi chỉ số MTBF, MTTR và cải tiến độ tin cậy'; Actions = @('Tính toán hàng tháng tỷ lệ hoàn thành kế hoạch PM (PM Compliance %), MTBF và MTTR cho các máy nhóm A.', 'Phân tích nguyên nhân gốc các sự cố lớn (Breakdown Analysis) để điều chỉnh chu kỳ PM hoặc cải tiến kết cấu máy.') }
)
$Rules = @(
    'MTBF (Thời gian trung bình giữa các lần hỏng) = Tổng thời gian máy chạy thực tế / Số lần dừng hỏng ngoài kế hoạch (Càng cao càng tốt).',
    'MTTR (Thời gian trung bình để sửa chữa) = Tổng thời gian sửa chữa sự cố / Số lần hỏng (Càng thấp càng tốt).',
    'Tỷ lệ tuân thủ bảo trì phòng ngừa (PM Compliance %) = (Số phiếu PM hoàn thành đúng hạn / Tổng số phiếu PM theo kế hoạch) x 100% (Mục tiêu >= 90%).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết lập lịch Bảo trì phòng ngừa và Bảo trì năng suất toàn diện (TPM)'
            Category = 'Sản xuất, Chất lượng, ISO & An toàn'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}

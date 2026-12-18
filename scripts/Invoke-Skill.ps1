<#
.SYNOPSIS
PowerShell runner for standalone skill repository sls-b2b-proposal-quotation-builder.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sls-b2b-proposal-quotation-builder'
)

$ErrorActionPreference = 'Stop'
$SkillId = '179'
$SkillSlug = 'sls-b2b-proposal-quotation-builder'
$RepoUrl = 'https://github.com/vbc-official/sls-b2b-proposal-quotation-builder.git'

$RequiredInputs = @(
    @{ Field = 'Tóm tắt Discovery & MEDDIC'; Detail = 'Các nỗi đau cụ thể, mục tiêu định lượng (Metrics), tiêu chí đánh giá và tên người ra quyết định bên phía khách hàng.' },
    @{ Field = 'Phạm vi sản phẩm/dịch vụ (Scope of Work)'; Detail = 'Danh mục hạng mục triển khai, số lượng tài khoản/đơn vị, SLA hỗ trợ và các giới hạn không bao gồm (Out of Scope).' },
    @{ Field = 'Cấu trúc giá & Chính sách chiết khấu'; Detail = 'Đơn giá niêm yết, các gói lựa chọn (ví dụ: Standard/Pro/Enterprise), thuế VAT và thẩm quyền giảm giá được duyệt.' },
    @{ Field = 'Điều khoản thương mại & Tiến độ'; Detail = 'Lộ trình triển khai dự kiến, điều kiện nghiệm thu, lịch thanh toán (đặt cọc/tất toán) và thời hạn hiệu lực báo giá.' }
)
$Checklist = @(
    'Bộ Proposal hoàn chỉnh (PDF) gồm Executive Summary, SOW, Lộ trình, Case Study và Điều khoản thương mại.',
    'Bảng báo giá chi tiết có tách bạch VAT, phí một lần/định kỳ và các gói lựa chọn (Good-Better-Best).',
    'Bảng tính ROI hoặc bài toán hoàn vốn đi kèm thuyết phục Economic Buyer.',
    'Checklist rà soát lỗi chính tả, tên khách hàng, công thức tính tổng tiền và thời hạn hiệu lực trước khi gửi.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Soạn thảo Hồ sơ năng lực, Proposal và Báo giá B2B chuyên nghiệp'
            Category = 'Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng'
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

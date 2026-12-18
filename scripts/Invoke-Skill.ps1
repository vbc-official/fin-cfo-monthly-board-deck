<#
.SYNOPSIS
PowerShell runner for standalone skill repository fin-cfo-monthly-board-deck.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fin-cfo-monthly-board-deck'
)

$ErrorActionPreference = 'Stop'
$SkillId = '250'
$SkillSlug = 'fin-cfo-monthly-board-deck'
$RepoUrl = 'https://github.com/vbc-official/fin-cfo-monthly-board-deck.git'

$RequiredInputs = @(
    @{ Field = 'Kết quả tài chính tháng (Actual)'; Detail = 'Management P&L (MTD & YTD), Số dư tiền mặt, Dòng tiền thực tế và Bảng cân đối tóm tắt.' },
    @{ Field = 'Số liệu Ngân sách & Kỳ trước'; Detail = 'Budget tháng, Forecast cập nhật (Latest Estimate) và số liệu cùng kỳ năm trước (YoY).' },
    @{ Field = 'KPI vận hành & Thương mại'; Detail = 'Đơn hàng mới, CAC/LTV, DSO/DIO/DPO, sản lượng, tỷ lệ chuyển đổi hoặc tiến độ dự án trọng điểm.' },
    @{ Field = 'Các vấn đề cần HĐQT quyết định'; Detail = 'Đề xuất điều chỉnh ngân sách, phê duyệt CapEx, hạn mức vay hoặc xử lý rủi ro phát sinh.' }
)
$Checklist = @(
    'Bộ khung Slide CFO Monthly Board Deck (10-12 slides chuẩn mực, trực quan).',
    'Trang Executive Summary & KPI Scorecard 1 trang với trạng thái Xanh/Vàng/Đỏ.',
    'Biểu đồ Variance Bridge (Giải trình chênh lệch EBITDA/Doanh thu) và Dự báo cả năm (Full-Year LE).',
    'Bảng theo dõi Quyết định & Hành động (Decision & Action Tracker) giữa các kỳ họp.'
)

$WorkflowSteps = @(
    @{ Step = 'Xây dựng Trang Tóm tắt điều hành (Executive Summary - 1 trang)'; Actions = @('Tóm tắt 3 điểm sáng (Wins), 3 điểm đáng lo ngại (Watchouts/Risks) và 3 quyết định cần HĐQT/CEO thông qua ngay trong kỳ họp.', 'Đính kèm Bảng thẻ điểm nhanh (KPI Scorecard) với màu sắc Xanh/Vàng/Đỏ cho Doanh thu, Lợi nhuận gộp, EBITDA, Tiền mặt cuối kỳ và Runway.') },
    @{ Step = 'Trình bày Kết quả kinh doanh (P&L) và Thác nước chênh lệch (Variance Bridge)'; Actions = @('Hiển thị bảng P&L cô đọng (10-15 dòng cốt lõi) với các cột: Tháng hiện tại (Actual vs Budget vs MoM) và Lũy kế năm (YTD Actual vs YTD Budget vs YoY).', 'Dùng biểu đồ Thác nước (EBITDA Bridge / Profit Waterfall) giải thích trực quan nguyên nhân tăng/giảm lợi nhuận so với ngân sách.') },
    @{ Step = 'Báo cáo Tiền mặt, Vốn lưu động và Dự báo cuốn chiếu (Cash & Outlook)'; Actions = @('Trình bày số dư tiền mặt hiện tại, dòng tiền thuần trong tháng, tiến độ thu nợ AR quá hạn và dự báo dòng tiền 13 tuần tới.', 'Cập nhật Dự báo cả năm (Full-Year Forecast = YTD Actual + Remaining Months Forecast) để HĐQT thấy rõ khả năng đạt kế hoạch năm.') },
    @{ Step = 'Phân tích hiệu suất theo Mảng kinh doanh / Đơn vị (Segment Deep-dive)'; Actions = @('Đi sâu vào 1-2 mảng kinh doanh hoặc chi nhánh có biến động lớn nhất trong tháng (tốt vượt bậc hoặc sụt giảm mạnh).', 'Gắn số liệu tài chính với động lực vận hành thực tế (ví dụ: biên gộp giảm 2% do chi phí vận chuyển tăng hoặc thay đổi cơ cấu sản phẩm).') },
    @{ Step = 'Hoàn thiện Kế hoạch hành động (Action Tracker) và Rà soát trước cuộc họp'; Actions = @('Cập nhật trạng thái các hành động đã cam kết từ cuộc họp tháng trước (Done / In Progress / Delayed) để giữ tính giải trình.', 'Kiểm tra chéo 100% tính nhất quán của con số giữa các slide và gửi tài liệu đọc trước (Pre-read) ít nhất 48 giờ trước cuộc họp HĐQT.') }
)
$Rules = @(
    'Cấu trúc chuẩn CFO Board Deck (10-12 slides): (1) Executive Summary -> (2) KPI Scorecard -> (3) P&L & Variance Bridge -> (4) Segment Performance -> (5) Cash Flow & 13W Forecast -> (6) Working Capital (AR/AP/Inventory) -> (7) Full-Year Outlook -> (8) Action Plan & Decisions Needed.',
    'Quy tắc 1 slide - 1 thông điệp: Tiêu đề slide phải nêu kết luận (Action Title), không đặt tiêu đề chung chung kiểu ''Báo cáo doanh thu''.',
    'Full-Year Latest Estimate (LE) = Lũy kế thực tế YTD + Dự báo cập nhật các tháng còn lại trong năm.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Soạn Báo cáo tài chính quản trị hằng tháng trình Hội đồng quản trị'
            Category = 'Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn'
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

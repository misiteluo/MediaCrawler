# 在这里修改创作者和保存目录。
# 填写完整主页链接或 sec_user_id。
$CreatorUrl = 'https://www.douyin.com/user/示例SEC_USER_ID'

$CreatorName = '创作者名称'

# 按作品的北京时间发布日期筛选。日期格式为 YYYY-MM-DD。
# 只填 $StartDate：下载从这一天起发布的作品，含当天。
# 只填 $EndDate：下载截至这一天发布的作品，含当天。
# 两项都填：下载起止日期之间发布的作品，含首尾两天。填同一天时只下载当天的作品。
# 两项都留空：下载该创作者所有可访问的作品。
$StartDate = ''

$EndDate = ''

$DataRoot = "data/douyin/$CreatorName"

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($CreatorUrl) -or $CreatorUrl.Contains('示例')) {
    throw '请在脚本顶部填写目标创作者主页链接或 ID。'
}

if ([string]::IsNullOrWhiteSpace($CreatorName)) {
    throw '请在脚本顶部填写创作者的目录名。'
}

Push-Location -LiteralPath $PSScriptRoot
try {
    $crawlerArgs = @(
        '--platform', 'dy'
        '--lt', 'qrcode'
        '--type', 'creator'
        '--creator_id', $CreatorUrl
        "--creator_start_date=$StartDate"
        "--creator_end_date=$EndDate"
        '--save_data_path', $DataRoot
        '--creator_output_layout'
        '--save_data_option', 'json'
        '--crawler_max_notes_count', '999999'
        '--get_media', 'true'
        '--get_comment', 'false'
        '--max_concurrency_num', '1'
    )
    & uv run main.py @crawlerArgs
    exit $LASTEXITCODE
} finally {
    Pop-Location
}

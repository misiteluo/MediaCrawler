# 在这里修改创作者和保存目录。
# 填写完整主页链接，尽量保留 xsec_token 和 xsec_source。
$CreatorUrl = 'https://www.xiaohongshu.com/user/profile/示例用户ID?xsec_token=示例TOKEN&xsec_source=pc_search'

$CreatorName = '创作者名称'

$DataRoot = "data/xhs/$CreatorName"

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
        '--platform', 'xhs'
        '--lt', 'qrcode'
        '--type', 'creator'
        '--creator_id', $CreatorUrl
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

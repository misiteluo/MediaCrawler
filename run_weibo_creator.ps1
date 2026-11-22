# 在这里修改创作者和保存目录。
# 例如主页为 https://weibo.com/u/5756404150，用户 ID 就是 5756404150。
$CreatorId = '示例微博数字用户ID'

$DataRoot = 'data/weibo/创作者名称'

$ErrorActionPreference = 'Stop'

if ($CreatorId -notmatch '^[0-9]+$') {
    throw '请在脚本顶部填写微博创作者的数字用户 ID。'
}

if ([string]::IsNullOrWhiteSpace($DataRoot)) {
    throw '请在脚本顶部填写保存目录。'
}

Push-Location -LiteralPath $PSScriptRoot
try {
    $crawlerArgs = @(
        '--platform', 'wb'
        '--lt', 'qrcode'
        '--type', 'creator'
        '--creator_id', $CreatorId
        '--save_data_path', $DataRoot
        '--get_media', 'true'
        '--get_comment', 'false'
        '--max_concurrency_num', '1'
    )
    & uv run main.py @crawlerArgs
    exit $LASTEXITCODE
} finally {
    Pop-Location
}

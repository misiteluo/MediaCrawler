#!/usr/bin/env bash

set -euo pipefail

# 抖音创作者主页采集及媒体下载脚本（macOS）
#
# 使用前准备：
# 1. 在项目根目录执行 `uv sync` 安装 Python 依赖，并确保 Node.js >= 16。
# 2. 默认 CDP 模式需要在 Chrome 中打开 chrome://inspect/#remote-debugging，
#    开启 "Allow remote debugging for this browser instance"，并提前登录抖音。
# 3. 将下面 CREATOR_URL 修改为目标创作者主页的完整链接，也可以填写 sec_user_id。
# 4. CREATOR_NAME 设置创作者的目录名，保存到 data/douyin/<创作者名>/。
#
# 需要在 config/base_config.py 中确认：
# - ENABLE_GET_MEDIA = True：下载视频和图文图片；本脚本传入 --get_media true，强制开启媒体下载。
# - ENABLE_GET_COMMENTS：是否采集一级评论。本脚本传入 --get_comment false，会覆盖该配置；如需评论，将脚本参数改为 true。
# - ENABLE_GET_SUB_COMMENTS：是否采集二级评论；不需要时保持 False。
# - CRAWLER_MAX_COMMENTS_COUNT_SINGLENOTES：每个作品最多采集的一级评论数。
# - CRAWLER_MAX_SLEEP_SEC：请求及媒体下载间隔秒数，建议设为 3 或更大。
# - ENABLE_CDP_MODE：True 使用本机 Chrome；False 使用 Playwright 浏览器。
# - CDP_CONNECT_EXISTING：True 连接已开启远程调试的 Chrome。
# - CDP_DEBUG_PORT：Chrome 远程调试端口，默认 9222。
#
# 创作者模式会持续翻页，按下方日期范围保存作品和下载媒体。

CREATOR_URL="https://www.douyin.com/user/示例SEC_USER_ID"

CREATOR_NAME="创作者名称"

# 按作品的北京时间发布日期筛选。日期格式为 YYYY-MM-DD。
# 只填 START_DATE：下载从这一天起发布的作品，含当天。
# 只填 END_DATE：下载截至这一天发布的作品，含当天。
# 两项都填：下载起止日期之间发布的作品，含首尾两天。填同一天时只下载当天的作品。
# 两项都留空：下载该创作者所有可访问的作品。
START_DATE=""

END_DATE=""

CREATOR_DATA_ROOT="data/douyin/$CREATOR_NAME"

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

uv run main.py \
  --platform dy \
  --lt qrcode \
  --type creator \
  --creator_id "$CREATOR_URL" \
  --creator_start_date="$START_DATE" \
  --creator_end_date="$END_DATE" \
  --save_data_path "$CREATOR_DATA_ROOT" \
  --creator_output_layout \
  --save_data_option json \
  --crawler_max_notes_count 999999 \
  --get_media true \
  --get_comment false \
  --max_concurrency_num 1

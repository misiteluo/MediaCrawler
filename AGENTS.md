# MediaCrawler 分支维护说明

本仓库是 `misiteluo/MediaCrawler`，对应远端 `origin`。远端 `upstream` 指向 `NanmiCoder/MediaCrawler`，同步目标为 `upstream/main`。下表以本地已合入的上游提交 `6b1f169` 为基线，覆盖已提交差异和当前工作区的抖音日期筛选。

## 分支改动索引

| 功能与检索关键词 | 入口与实现 | 同步后核对的行为 |
| --- | --- | --- |
| 创作者一键下载、独立保存目录 | `run_douyin_creator.{sh,ps1}`、`run_xhs_creator.{sh,ps1}`、`run_weibo_creator.{sh,ps1}`。Windows 入口见 `README.md`。历史提交 `6dc9bab`、`8a8bcab`、`f053a2f`、`580d9c1`、`570af6a`、`42b2f4c`。 | macOS 和 Windows 共六个脚本。按创作者名称保存至 `data/<平台>/<创作者名>/`，默认下载媒体、关闭评论、输出 JSON。微博使用数字用户 ID，抖音可用主页链接或 `sec_user_id`，小红书主页链接保留已有的 `xsec_token` 和 `xsec_source`。 |
| 创作者输出布局、`--creator_output_layout`、`CREATOR_OUTPUT_LAYOUT` | `cmd_arg/arg.py`、`config/base_config.py`、`media_downloader/downloader.py` 的 `_media_location`、`tools/async_file_writer.py` 的 `_get_file_path`。历史提交 `02c0245`、`580d9c1`，当前统一布局见 `46ae3e7`。 | 创作者脚本显式启用此布局。JSON/JSONL 直接放在指定目录，图片和视频分别在该目录下的 `images/`、`videos/`。媒体查重和保存使用同一命名规则，普通媒体文件名带作品 ID。默认调用继续使用上游目录结构。 |
| 抖音作品发布日期、`--creator_start_date`、`--creator_end_date` | 抖音两份脚本顶部的日期配置，`cmd_arg/arg.py` 的参数校验，`config/dy_config.py` 的 `DY_CREATOR_DATE_RANGE`，`media_platform/douyin/core.py` 的 `get_creators_and_videos` 和 `fetch_creator_video_detail`。 | 仅用于抖音创作者模式。按北京时间的 `create_time` 筛选，包含起止当天，空值表示该端不限。持续分页，在保存作品记录、下载媒体和采集评论前应用筛选。 |

## 同步上游

1. 开始同步前用 `git status --short` 确认工作区改动。刷新 `upstream/main` 后，在当前分支查看共同基点、分支提交和包含工作区改动的文件差异。

   ```bash
   git merge-base upstream/main HEAD
   git log --right-only --cherry-pick --no-merges --oneline upstream/main...HEAD
   git diff --name-status "$(git merge-base upstream/main HEAD)"
   git ls-files --others --exclude-standard
   ```

2. 合并时根据上表检索同名参数、方法和脚本。以当前分支对共同基点的实际差异为准。上游已有等效实现时，核对脚本入口、日期边界和输出路径是否兼容。
3. 合并后检查六个脚本的参数和保存路径，验证日期留空、单边日期、同一天和起止日期颠倒的行为。更新上表的基线及受影响的文件路径。

## 脚本顶部的可编辑配置

在 Bash 和 PowerShell 脚本顶部，每个人工填写的配置变量单独占一行，相邻配置之间空一行。创作者标识、目录名、保存路径、开始日期和结束日期都采用这个格式。这样 IntelliJ IDEA 可以在左侧栏把相邻变量的修改显示为独立的变更块，方便逐项点击蓝色标记还原。

```bash
START_DATE=""

END_DATE=""
```

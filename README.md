# Rules

直连规则集镜像。数据来自上游 [`Loyalsoldier/surge-rules`](https://github.com/Loyalsoldier/surge-rules) 的 `direct.txt`，按每 **9999 条** 切分为 11 个文件，可通过 jsDelivr / GitHub Raw 直接引用。

## 一、镜像地址

三个 CDN 互为备份，内容完全相同（`release` 与 `main` 分支内容一致）：

| 类型 | 地址模板 |
| --- | --- |
| jsDelivr（推荐，全球 CDN） | `https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/<文件名>` |
| GitHub Raw | `https://raw.githubusercontent.com/Libtiger/Rules/release/<文件名>` |
| GitHub 页面（查看/下载） | `https://github.com/Libtiger/Rules/blob/release/<文件名>` |

文件名即下表第一列，例如：

```
https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_01.txt
```

> jsDelivr 对 `@release` 这类分支地址有缓存（约 12 小时）。更新后如需立刻生效，访问一次
> `https://purge.jsdelivr.net/gh/Libtiger/Rules@release/<文件名>` 强制刷新即可。

## 二、文件列表

| 文件 | 行数 | jsDelivr 地址 |
| --- | --- | --- |
| `direct_part_01.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_01.txt |
| `direct_part_02.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_02.txt |
| `direct_part_03.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_03.txt |
| `direct_part_04.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_04.txt |
| `direct_part_05.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_05.txt |
| `direct_part_06.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_06.txt |
| `direct_part_07.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_07.txt |
| `direct_part_08.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_08.txt |
| `direct_part_09.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_09.txt |
| `direct_part_10.txt` | 9999 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_10.txt |
| `direct_part_11.txt` | 8742 | https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_11.txt |
| **合计** | **108732** | |

各分片按文件名顺序拼接后与上游原文完全一致，未做去重、排序或改写。

## 三、使用示例

Surge / Clash / sing-box 等支持远程规则集的客户端，按需引用单个或多个分片，例如 Clash：

```yaml
rule-providers:
  direct-01:
    type: http
    behavior: domain
    url: "https://cdn.jsdelivr.net/gh/Libtiger/Rules@release/direct_part_01.txt"
    path: ./ruleset/direct-01.txt
    interval: 86400
```

全部 11 个分片写进配置即可覆盖完整列表。

## 四、数据源

```
https://cdn.jsdelivr.net/gh/Loyalsoldier/surge-rules@release/ruleset/direct.txt
```

上游仓库：<https://github.com/Loyalsoldier/surge-rules>

## 五、重新生成

```bash
bash split.sh
```

脚本会重新下载上游文件、按 9999 行切分并覆盖本目录下的 `direct_part_*.txt`，随后提交并推送到 `main` 与 `release` 分支：

```bash
git add -A && git commit -m "Update direct rules" && git push origin main:main main:release
```

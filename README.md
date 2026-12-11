# Rules

分流规则镜像仓库。数据来自上游 `Loyalsoldier/surge-rules` 的 `direct.txt`（直连规则集），按每 **9999 条** 切分为多个文件。

## 文件说明

| 文件 | 行数 |
| --- | --- |
| `direct_part_01.txt` ~ `direct_part_10.txt` | 每份 9999 条 |
| `direct_part_11.txt` | 8742 条 |
| **合计** | **108732 条** |

各分片按文件名顺序拼接后与上游原文完全一致，未做去重、排序或改写。

## 数据源

```
https://cdn.jsdelivr.net/gh/Loyalsoldier/surge-rules@release/ruleset/direct.txt
```

上游仓库：<https://github.com/Loyalsoldier/surge-rules>

## 重新生成

```bash
bash split.sh
```

脚本会重新下载上游文件、按 9999 行切分并覆盖本目录下的 `direct_part_*.txt`。

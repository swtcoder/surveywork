# My Skills Repository

Claude Code Skill 集合仓库，按需拖入项目 `.claude/skills/` 使用。

## surveywork — 学术文献处理流水线

端到端文献调研工具链：从 WoS 导出 → 筛选 → 排序 → PDF 解析 → 精读 → 综述生成。

### Skill 一览

| Skill | 功能 | 可独立使用 |
|-------|------|-----------|
| `wos_parser` | 解析 WoS 导出文件（txt/ris），分配双序号 | 是 |
| `paper_filter` | 基于标题摘要 AI 初筛，排除不相关文献 | 是 |
| `paper_prioritizer` | 多维打分排序，推荐下载/阅读顺序 | 是 |
| `pdf_processor` | PDF→TXT 提取 + 公式符号修复 | 是 |
| `paper_deep_reader` | 精读提取结构化信息（方法/数据/结论） | 是 |
| `review_generator` | 汇总生成综述文档/HTML | 是 |
| `academic_pipeline` | 编排上述全部步骤，一键执行 | 否 |

### 依赖

- Python 3.10+
- PyMuPDF (pdf_processor)
- pandas (wos_parser, paper_filter)
- DeepSeek API / Claude API (paper_filter, paper_deep_reader, review_generator)

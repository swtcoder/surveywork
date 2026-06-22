# SurveyWork — 学术文献综述 Skill 集合

一套用于 Claude Code 的文献综述自动化 Skill，覆盖从 WoS 解析到最终综述报告的全流程。

## 包含的 Skill

| Skill | 功能 | 需 Python | 需 API Key |
|-------|------|-----------|------------|
| `wos-parser` | 解析 WoS 导出文件 → CSV | ✓ | ✗ |
| `paper-filter` | AI 筛选论文（摘要评估） | ✗ | ✗ |
| `paper-prioritizer` | AI 优先级排序 + 分批 | ✗ | ✗ |
| `pdf-processor` | PDF → TXT + 公式修复 | ✓ | ✗ |
| `paper-deep-reader` | AI 精读论文，提取结构化信息 | ✗ | ✗ |
| `review-generator` | AI 生成综述 HTML/MD/创新点汇总 | ✗ | ✗ |
| `academic-pipeline` | 一键跑通完整流水线 | — | ✗ |

> 所有 AI 分析类 Skill 直接使用 Claude Code 的能力执行，**不需要额外配置 API Key**。
> 仅 WoS 解析和 PDF 提取需要 Python 依赖。

## 快速开始

### 1. 安装

将需要的 skill 文件夹复制到项目的 `.claude/skills/` 目录下（注意：每个 skill 文件夹要直接放在 skills 目录下，不要套一层父文件夹）：

**完整安装（全部 7 个 skill）**：
```
你的项目/
└── .claude/
    └── skills/
        ├── wos-parser/
        │   ├── SKILL.md
        │   ├── scripts/
        │   ├── references/
        │   └── assets/
        ├── paper-filter/
        │   ├── SKILL.md
        │   └── references/
        ├── paper-prioritizer/
        │   └── SKILL.md
        ├── pdf-processor/
        │   ├── SKILL.md
        │   ├── scripts/
        │   └── references/
        ├── paper-deep-reader/
        │   ├── SKILL.md
        │   └── references/
        ├── review-generator/
        │   ├── SKILL.md
        │   ├── references/
        │   └── assets/
        └── academic-pipeline/
            └── SKILL.md
```

**按需安装（只装用到的）**：
```bash
# 例如只需要解析和筛选
cp -r surveywork/wos-parser 你的项目/.claude/skills/
cp -r surveywork/paper-filter 你的项目/.claude/skills/
```

### 2. 安装 Python 依赖（如使用 WoS 解析或 PDF 处理）

```bash
pip install -r requirements.txt
```

### 3. 使用

调用方式：在对话中输入 `/<skill名>` 即可触发。

**完整流水线**：
```
/academic-pipeline

WoS文件: savedrecs5.txt
研究目标: 你的研究目标描述
输出目录: ./output
```

**单独使用某个 Skill**：
```
/wos-parser          # 仅解析WoS
/paper-filter        # 仅筛选
/paper-prioritizer   # 仅排序
/pdf-processor       # 仅PDF处理
/paper-deep-reader   # 仅精读
/review-generator    # 仅生成综述
```

也可以用自然语言触发（匹配 SKILL.md 中定义的 triggers），如直接说"解析WoS"或"筛选论文"。

## 工作流程

```
WoS导出 (.txt)
    │
    ▼
/wos-parser ─────────────────→ papers_metadata.csv
    │
    ▼
/paper-filter ───────────────→ filtered_papers.csv
    │
    ▼
/paper-prioritizer ──────────→ priority_list.csv (高/中/低)
    │
    ▼
/pdf-processor ──────────────→ raw/*.txt + fixed/*.txt
    │
    ▼
/paper-deep-reader ──────────→ *.summary.md + all_summaries.json
    │
    ▼
/review-generator ───────────→ review.html + survey.md + innovation.md
```

## 运行输出目录

```
{output_dir}/
├── 01_metadata/          # WoS 解析结果
├── 02_filtered/          # 筛选和排序结果
├── 03_pdfs/              # PDF文件（手动放入）
├── 04_txts/              # 提取的文本
├── 05_summaries/         # 精读总结
└── 06_review/            # 最终综述
```

## 预置配置修改

以下配置文件可根据需求修改，无需改代码：

- `paper-filter/references/filter_criteria.md` — 筛选标准和评分维度
- `paper-deep-reader/references/extraction_fields.md` — 精读提取字段模板
- `review-generator/references/style_guide.md` — 综述风格指南
- `review-generator/assets/template.html` — HTML模板
- `review-generator/assets/layout_config.json` — 综述模块开关
- `review-generator/assets/sidebar_config.json` — 侧边栏筛选器配置

## 常见问题

**Q: 为什么筛选/精读不需要 API Key？**
A: 这些 Skill 通过 Claude Code 直接执行分析，利用 Claude 自身的理解能力。不需要额外配置。

**Q: 632 篇文章全部筛选需要多久？**
A: 取决于文章摘要长度。Claude Code 分批处理，每批约 20-30 篇，全程通常需数分钟。

**Q: WoS 文件解析失败？**
A: 确认导出时选择"纯文本 (.txt)"格式 + "全记录与参考文献"。支持标记格式和旧版纯文本格式。

**Q: PDF 提取出乱码？**
A: 扫描版 PDF 不支持文本提取。确保 PDF 是原生文字版本（非图片扫描）。

**Q: /skill-name 提示 Unknown command？**
A: 确认 skill 文件夹直接放在 `.claude/skills/` 下，不要套额外的父文件夹。检查 `.claude/skills/wos-parser/SKILL.md` 是否存在。

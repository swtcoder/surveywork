# 测试数据 & 快速体验

## 文件说明

| 文件 | 内容 | 大小 |
|------|------|------|
| `savedrecsTS.txt` | WoS 导出 — 50 篇 SLAM 相关论文 | 105 KB |
| `savedrecsTS2.txt` | WoS 导出 — 30 篇 SLAM 相关论文 | 51 KB |
| `EBSCO-FullText-06_22_2026.pdf` | 综述论文 PDF（EBSCO 下载） | 5.4 MB |
| `A_Survey_of_Visual_SLAM_in_Dynamic_Environment...pdf` | 综述论文 PDF | 2.9 MB |

## 系统要求

```bash
pip install -r ../surveywork/requirements.txt
```

## 测试步骤

以下命令在**你的项目目录**（通过 `install.sh` 安装过 skill 的目录）下执行。

### 1. 解析 WoS 文件

把测试数据中的 WoS 文件复制到项目目录，然后在 Claude Code 中：

```
/wos-parser

WoS文件: demo/savedrecsTS.txt
输出目录: ./output
```

预期输出：`output/01_metadata/papers_metadata.csv`，包含 50 篇论文的元数据。

### 2. 筛选论文

```
/paper-filter

输入CSV: output/01_metadata/papers_metadata.csv
研究目标: visual SLAM in dynamic environments
```

预期：排除不相关论文，输出 `output/02_filtered/filtered_papers.csv`。

### 3. 优先级排序

```
/paper-prioritizer

输入CSV: output/02_filtered/filtered_papers.csv
```

预期：论文按相关性打分（高/中/低），输出 `output/02_filtered/priority_list.csv`。

### 4. PDF 文本提取

先手动把 PDF 文件放入 `output/03_pdfs/`，然后：

```
/pdf-processor

PDF目录: output/03_pdfs/
输出目录: output/04_txts/
```

预期：提取出的文本保存在 `output/04_txts/raw/`，公式修复版在 `output/04_txts/fixed/`。

### 5. 精读论文

```
/paper-deep-reader

输入目录: output/04_txts/
输出目录: output/05_summaries/
```

预期：每篇论文生成 `.summary.md`，汇总文件为 `all_summaries.json`。

### 6. 生成综述

```
/review-generator

总结目录: output/05_summaries/
输出目录: output/06_review/
```

预期：生成 `review.html`、`survey.md`、`innovation.md`。

### 一键跑通

如果不想分步执行，也可以：

```
/academic-pipeline

WoS文件: demo/savedrecsTS.txt
研究目标: visual SLAM in dynamic environments, focusing on geometric to semantic approaches
输出目录: ./output
```

会自动按序执行上面 6 个步骤。

## 注意

- 所有 AI 分析步骤（筛选/排序/精读/综述）由 Claude Code 执行，**不需要额外 API Key**
- 仅 WoS 解析和 PDF 提取需要 Python 依赖
- PDF 必须是原生文字版（非扫描图片），否则提取会失败

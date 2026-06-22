# SurveyWork — 学术文献综述 Skill 集合

端到端文献调研工具链：从 WoS 导出 → 筛选 → 排序 → PDF 解析 → 精读 → 综述生成。

## 安装

```bash
# 克隆仓库
git clone https://github.com/swtcoder/surveywork.git

# 一键安装（全部 7 个 skill + Python 依赖）
bash surveywork/install.sh /path/to/your-project --with-deps
```

也可以只安装部分：

```bash
bash surveywork/install.sh /path/to/your-project --skills wos-parser,paper-filter
```

Windows CMD:

```cmd
install.bat C:\your-project --skills wos-parser,paper-filter
```

## Skill 一览

| Skill | 功能 | 可独立使用 |
|-------|------|-----------|
| `wos-parser` | 解析 WoS 导出文件（txt/ris），分配双序号 | ✓ |
| `paper-filter` | 基于标题摘要 AI 初筛，排除不相关文献 | ✓ |
| `paper-prioritizer` | 多维打分排序，推荐下载/阅读顺序 | ✓ |
| `pdf-processor` | PDF→TXT 提取 + 公式符号修复 | ✓ |
| `paper-deep-reader` | 精读提取结构化信息（方法/数据/结论） | ✓ |
| `review-generator` | 汇总生成综述文档/HTML | ✓ |
| `academic-pipeline` | 编排上述全部步骤，一键执行 | 需以上全部 |

## 使用

在 Claude Code 对话中直接调用：

```
/wos-parser          # 解析 WoS 文件
/paper-filter        # 筛选论文
/paper-prioritizer   # 优先级排序
/pdf-processor       # PDF 文本提取
/paper-deep-reader   # 精读论文
/review-generator    # 生成综述
/academic-pipeline   # 一键跑通全流程
```

也可以用自然语言，如"解析 WoS"或"筛选论文"。

## 工作流程

```
WoS导出 (.txt)
    → /wos-parser      → papers_metadata.csv
    → /paper-filter    → filtered_papers.csv
    → /paper-prioritizer → priority_list.csv
    → /pdf-processor   → txt 文件
    → /paper-deep-reader → 结构化总结
    → /review-generator → review.html / survey.md
```

## 依赖

| 包 | 用途 |
|----|------|
| pandas ≥ 1.3 | WoS 解析 |
| PyMuPDF ≥ 1.19 | PDF 提取 |
| pikepdf ≥ 5.0 | PDF 修复 |

所有 AI 分析类 Skill 直接使用 Claude Code 的能力，**不需要额外 API Key**。

## 更多

详见 [surveywork/README.md](surveywork/README.md)。

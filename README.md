# Exam Paper Maker & Quiz Builder · ExamPress

Exam paper maker and quiz builder: pick questions from your own bank by topic and difficulty, lay them out as an A3 two-column Word paper with binding line and page numbers, plus answer page and blueprint table. Runs on your computer.

![ExamPress Live UI Demo](https://www.zhiyuanv.com/gifs/demo-exampress-en.gif)

## Features

- Pick questions from your own Word or Excel bank by topic, type and difficulty mix
- Check question counts and the total score, and say what is missing when the bank falls short
- Lay out an A3 two-column Word paper with binding line and page X of Y
- Generate a matching answer page and the paper's blueprint table (xlsx)
- Banks are read and papers made on your computer; only optional tagging sends questions to your model

# ExamPress：试卷排版与题库组卷

> 用老师自己的题库出卷：读 Word / Excel 题库，按题型、题量、分值、知识点和难度选题，排成 A3 横向两栏、带密封线和
> “第 X 页 共 Y 页”的 Word 试卷，同时生成按题号对齐的答案和这份卷子实际的双向细目表。选题和排版是确定的本机计算，不经过模型。

## 解决什么问题

老师出一份单元卷或期中卷，最费时间的不是挑题，而是排版：A3 两栏、左侧密封线（学校/班级/姓名/考号）、每栏页码、
题号从头连续、大题标题写清“共 N 小题，每小题 M 分”、答案另起一份并和题号对齐，还常要交一张双向细目表。
ExamPress 把这些一次做完，并在写完后回读核对。

| 步骤 | 做法 |
| --- | --- |
| 读题库 | Word：普通试卷也能直接当题库。题号可以手打（“1．/1./1、/第 1 题”）或用 Word 自动编号；题后可带【答案】【解析】【知识点】【难度】【分值】【题型】【认知层级】，或在文末“参考答案”里集中给答案（段落、“1～5 BCADA”、题号答案表格）；教师版里写在题中的答案（括号里、横线上、下划线格式、标红或标黄、选项打 √ 或加粗、句末字母、“故选 B”“Key: B”这类话、“答案要点”“评分标准”段落、“答案 | B”表格、整段红字、“解：”“答：”、隐藏字和白字）取出来放进答案、试卷上换成空的，拿不准的不改、出卷后逐题提醒；共用一段材料的几个小题合成一道题组；卷首注意事项、得分表、讲义里的知识条目不算题。Word 公式（OMML）、MathType 对象和图片连同关系文件一起搬进试卷。Excel / CSV：每行一题，表头含“题干”（“试题题干”“标准答案”“难易度”“选项 A”这类叫法也认，GBK 编码的 CSV 也能读）；xlsx 有名为“题库”的表就只读它，没有就读第一张，再加上按题型分表的那些（“单选”“多选”“判断”……），其余的表会在读题库结果里点名；表中间重复的表头和“备注：…”这类说明行跳过 |
| 选题 | 配比 = 各大题的题型 × 题量 × 分值，可加总分、目标难度（得分率 P，越大越容易）及允许偏差、易/中/难分值占比、知识点和认知层级的分值范围、必选 / 排除的题。知识点名在题库里没有同名的时，认包含它的（写“函数”能对上“二次函数的图象”）。用带随机种子的局部搜索找满足全部要求的一组，同一个种子结果相同；只换了数字的同类题（如“4 的倒数”“9 的倒数”）能避开就不同时选 |
| 凑不齐 | 不出卷，逐条说明差多少：哪类题差几道、哪个知识点最多只能凑出几分、总分多或少几分、难度偏了多少；`force` 时按最接近的一组照样排 |
| 排版 | A3 横向两栏；密封线是页眉里锚定的竖排文本框（正面左侧带填写栏，反面右侧只有线，奇偶页不同页眉 + 对称页边距），也可只放第一页或不要；页脚每栏“第 X 页 共 Y 页”（PAGE / NUMPAGES 域，左栏 2×PAGE−1、右栏 2×PAGE），也可每面一个；标题、考试时间、注意事项、得分栏；选项按实际宽度一行排 4 个、2 个或 1 个；各题库字号、缩进不一样的，题干统一成试卷的字号 |
| 答案 | A4，选择题答案排成题号 / 答案表，其余按“N．（S 分）”列答案和【解析】，题号与试卷一致 |
| 细目表 | `<标题>-双向细目表.xlsx`：知识点 × 认知层级（没标层级时用易 / 中 / 难）的题号和分值、逐题明细、汇总 |
| 回读核对 | 写出后从磁盘读回：纸张和方向、栏数、题号 1..N 连续、大题分值合计 = 满分、公式图片数量、每个关系指向的部件都在、密封线和页码域都在、答案题数、细目表行数和合计 |
| 答案泄漏复查 | 出卷后重新打开试卷和答案页逐题比：同一个答案是不是也印在卷上、还有没有隐藏字和“答案”“解析”“评分标准”这类字、各选项格式是不是一致；题库里没找到答案的题也会点名，因为答案可能还留在题面里。可能有问题的题列在结果最上面（页面、命令行、MCP 都有）。规则认不全所有写法，图片和文本框里的答案也看不出来：**发给学生前请打开试卷通读一遍** |

配比里写了知识点要求时，没有知识点的题不选（必选题除外）。

插件自己的工具和命令默认只回统计和题号；要看题目列表时（`includeQuestions` / `read --questions`）题干里的手机号、电话、身份证号、邮箱、微信等会遮掉。
宿主里的模型如果自己去读题库文件，读到什么不在插件控制之内；技能里要求它不这样做。

题库没标知识点或难度时，可以让模型补标：插件只把缺标注的题（遮掉手机号、电话、身份证号、邮箱、微信等）交给你正在用的模型，
模型每条标注都要逐字引用题干，插件核对引用确实在题里才收下，存到题库旁边的 `<题库名>.exampress-tags.json`，题库文件本身不改；
细目表里这些题标“模型补标，需人工复核”。

## 用法

| 入口 | 怎么用 |
| --- | --- |
| 命令行 | `exampress read 题库.docx [--questions] [--json]`；`exampress build 题库.docx --blueprint 配比.json --title "期中测试" [--subtitle 七年级数学] [--subject 数学] [--minutes 90] [--seal every\|first\|none] [--page-numbers column\|sheet] [--seed N] [--out-dir D] [--force] [--no-write] [--json]`（没满足配比时退出码 1，输入有误 2，需要 Pro 3）；`exampress tag-prepare 题库.docx [--offset N] [--all]`、`exampress tag-apply 题库.docx --tags 标注.json`；`exampress demo` 写出示例题库和配比 |
| MCP 工具 | `exampress_read_bank`（默认不回题干）、`exampress_build_paper`、`exampress_prepare_tags`、`exampress_apply_tags`、`exampress_open_page` |
| 本机页面 | 打开题库 → 看统计和缺标注提醒 → 填配比 → 组卷并排版 → 看核对结果 → 下载试卷 / 答案 / 细目表；`?demo=1` 用随包示例题库（虚构题目）组一份卷；没有 Pro 时，读题库、补标注、选题、细目表预览和核对不限次，无需登录；10 道题以内的卷子三份文件完整写出，内置示例全程免费（下载也免费）；超过 10 道题的卷子写出文件需要 Pro（¥19.9 终身买断，海外 $5），这时选题和核对结果照常给出，开通后写出的就是这一份；`?file=` 打开本机题库时三份文件写在题库旁边 |
| DeepSeek Harness | 技能 `exampress`（调用随包命令行）、右侧栏标签页（在 .docx / .xlsx / .csv 题库上打开）、`/exampress` 指令（读题库统计） |

配比文件示例：

```json
{
  "sections": [
    { "type": "选择题", "count": 10, "score": 3 },
    { "type": "填空题", "count": 6, "score": 3 },
    { "type": "解答题", "count": 6, "scores": [8, 8, 8, 8, 10, 10] }
  ],
  "totalScore": 100,
  "difficulty": { "target": 0.7, "tolerance": 0.08 },
  "topics": [{ "name": "有理数", "minScore": 12 }]
}
```

“选择题”也匹配题库里的“单项选择题”“单选题”；解答类（计算题、作文……）题库里有同名题型时只用同名的。

## 不做什么

不带题库、真题、字体或学校模板；题目只来自你给的题库，不会替你上网找；不做机器阅卷和答题卡（答题卡要适配各校阅卷系统，放到第二版）。
难度是按题库里标的得分率估算的，不代表真实考试结果；打印前请在 Word 或 WPS 里看一遍版面。
每栏一个页码用的是 Word 的嵌套域，LibreOffice 和一些预览器不会计算，会显示成“第 11 页 共 22 页”这样的数字；
要在这些软件里看或打印，选每面一个页码（`--page-numbers sheet`）。

## 目录

| 部分 | 文件 |
| --- | --- |
| 核心 | `src/core/`：`bank-docx.ts`、`bank-table.ts`、`bank.ts`、`numbering.ts`、`options.ts`、`package.ts`（读题库）、`select.ts` + `search.ts`（选题和差额）、`paper.ts` + `ooxml.ts` + `paragraph.ts`（试卷和答案）、`report.ts` + `xlsx.ts`（细目表）、`verify.ts`（回读核对）、`format.ts` + `leads.ts` + `outliers.ts` + `inline-answers.ts`（取出写在题里的答案）、`leak-check.ts` + `leak-lines.ts`（答案泄漏复查）、`tagging.ts`（补标注往返）、`demo.ts`（示例题库）、`xml.ts`、`zip.ts` |
| 读写文件 | `src/work.ts`：读题库、写三份文件并回读、标注表、Pro 门禁 |
| 宿主入口 | `src/cli.ts`、`src/mcp.ts`、`src/server.ts` + `web/`、`packages/harness/`（DeepSeek Harness 插件） |
| 账号、安装、发布 | `src/account.ts`、`src/install.ts`、`release.config.mjs`、`plugin.json`，全部来自云帆共享包 |
| 测试 | `test/`：样例题库由 `test/samples.ts` 和 `src/core/demo.ts` 现场生成（虚构题目）；`test/platform/` 是真宿主、真模型用例；`test/real/` 是真 DeepSeek Harness 走查；`test/xsd/` 是 ECMA-376 的 schema |

依赖：fflate 0.8.4（MIT）、saxes 6.0.0（ISC）、string-width 8.1.0（MIT），以及共享的 @modelcontextprotocol/sdk、zod；随包的第三方许可证在 `dist/bin/THIRD_PARTY_NOTICES.txt`。
设计取舍、竞品和资料来源见 [`brief.md`](brief.md)。

## 命令

```sh
npm install
npm run build          # 宿主清单 → 打包程序、页面和 DeepSeek Harness 插件 → 组装各宿主的包（dist/）
npm run check          # 类型检查 + 全部测试 + 宿主清单核对 + 产物核对
node scripts/pack-harness.mjs   # 把 DeepSeek Harness 插件打成 dist/release/*.tgz（统一测试平台安装用）
```

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-exam-paper-quiz-builder-exampress
```

### Claude Code, Codex and Cursor

```bash
npx -y exam-paper-quiz-builder-exampress-mcp@latest install
```

The same program also runs as `exampress mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/exampress.html

```bash
exampress --help
```

<!-- related-plugins:start (generated by scripts/sync-related-plugins.mjs; edit scripts/related-plugins.json instead) -->
## More plugins from Zhiyuan Vision · 同作者的其他插件

Free and paid DeepSeek Harness / VS Code / Cursor / Claude Code plugins from the same team. If this one helps, a ⭐ on its repository helps others find it. 同一团队的其他插件，觉得有用欢迎到仓库点个 ⭐。

- **[AI Notes & To-Do for Focus · NoteHandoff](https://github.com/gifts1912/ai-notes-memo-todo-agent-task-manager-notehandoff)** — AI笔记·待办·任务交接 · NoteHandoff
- **[Markdown Mindmap · Inkmap](https://github.com/gifts1912/markdown-mindmap-inkmap)** — Markdown 思维导图 · Inkmap
- **[AI Humanizer & Chinese Rewrite · PlainTone](https://github.com/gifts1912/ai-humanizer-chinese-rewrite-plaintone)** — 去AI味改写与文章润色 · PlainTone
- **[AI Slop UI Linter & WCAG Contrast · DomCraft](https://github.com/gifts1912/frontend-ui-design-linter-domcraft)** — 前端去AI味与UI规范检查 · DomCraft
- **[Git Diff Review & Split Commit · ClaimDiff](https://github.com/gifts1912/ClaimDiff)** — AI代码审查与Git拆分提交 · ClaimDiff
- **[AI Chat History & Session Handoff · WarmPass](https://github.com/gifts1912/ai-chat-history-resume-session-handoff-claude-code-codex-cursor-warmpass)** — AI 对话历史续聊与会话迁移 · WarmPass

<details>
<summary>All 64 plugins · 全部 64 个插件</summary>

- **[i18n Missing Keys & Locale Sync · GlotGrid](https://github.com/gifts1912/GlotGrid)** — 国际化漏翻检查与硬编码扫描 · GlotGrid
- **[Visual Regression & E2E Testing · ProofStage](https://github.com/gifts1912/ProofStage)** — 视觉回归测试与截图对比 · ProofStage
- **[Visual Data Pipeline & DAG Workflow · WireDag](https://github.com/gifts1912/WireDag)** — 可视化工作流与数据管道增量重跑 · WireDag
- **[Token Cost Estimate & Budget Limit · TokenLid](https://github.com/gifts1912/token-cost-budget-limit-tokenlid)** — Token费用预估与预算止损 · TokenLid
- **[Undo Delete & File Snapshot · UndoVault](https://github.com/gifts1912/undo-delete-file-snapshot-undovault)** — AI误删恢复与文件快照回滚 · UndoVault
- **[Secret Scan & SBOM License Check · ShipShield](https://github.com/gifts1912/ShipShield)** — 密钥泄露检查与代码安全扫描 · ShipShield
- **[Codebase Graph & Blast Radius · ArchLens](https://github.com/gifts1912/codebase-architecture-code-graph-dependency-impact-analysis-archlens)** — 代码依赖图与改动影响分析 · ArchLens
- **[ER Diagram & SQL Migration Risk · SchemaDock](https://github.com/gifts1912/SchemaDock)** — 数据库ER图与SQL迁移风险检查 · SchemaDock
- **[Citation & Reference Checker · CiteProof](https://github.com/gifts1912/citation-reference-checker-citeproof)** — 参考文献核查与虚假引用检查 · CiteProof
- **[Duplicate Invoice & Expense Report · InvoSift](https://github.com/gifts1912/invoice-duplicate-expense-report-invosift)** — 电子发票查重与报销表 · InvoSift
- **[Thesis Defense PPT & Slides · DefenseDeck](https://github.com/gifts1912/thesis-defense-ppt-defensedeck)** — 论文答辩PPT与开题报告PPT · DefenseDeck
- **[Research Paper & PDF Translator · PaperLucid](https://github.com/gifts1912/pdf-translator-research-paper-translation-bilingual-paperlucid)** — 英文论文翻译与PDF文献翻译 · PaperLucid
- **[Journal Figure & Three-Line Table · PaperPlot](https://github.com/gifts1912/scientific-figure-three-line-table-paperplot)** — 论文作图与三线表 · PaperPlot
- **[Thesis Format & Word Template · ThesisFit](https://github.com/gifts1912/thesis-format-word-template-thesisfit)** — 毕业论文排版与论文格式调整 · ThesisFit
- **[Resume Optimizer & JD Match · CVTailor](https://github.com/gifts1912/resume-optimizer-jd-match-cvtailor)** — 简历优化与JD岗位匹配 · CVTailor
- **[Payslip Generator & Payroll Split · PaySlice](https://github.com/gifts1912/payslip-payroll-split-payslice)** — 工资条拆分与工资表加密 · PaySlice
- **[Official Document Format & Gongwen · RedMast](https://github.com/gifts1912/gongwen-official-document-format-redmast)** — 公文排版与公文格式检查 · RedMast
- **[Tender Compliance & Bid Checker · BidMatch](https://github.com/gifts1912/tender-bid-checker-bidmatch)** — 标书检查与投标文件响应核对 · BidMatch
- **[Grade Analysis & Student Comments · GradeNote](https://github.com/gifts1912/grade-analysis-student-comments-gradenote)** — 成绩分析与学生评语生成 · GradeNote
- **[Shenlun Essay Grading & Feedback · ScoreLens](https://github.com/gifts1912/shenlun-essay-grading-scorelens)** — 申论批改与采分点分析 · ScoreLens
- **[WeChat Markdown & Article Format · WeLayout](https://github.com/gifts1912/wechat-markdown-article-format-welayout)** — 公众号排版与Markdown转公众号 · WeLayout
- **[Content Repurpose & Cross-Post · CrossPost](https://github.com/gifts1912/multi-platform-content-repurpose-crosspost)** — 一稿多发与公众号转小红书 · CrossPost
- **[Banned Words & Ad Compliance · PostGuard](https://github.com/gifts1912/banned-words-ad-compliance-postguard)** — 违禁词检测与广告法极限词 · PostGuard
- **[Writing Style & Content Analytics · PenPrint](https://github.com/gifts1912/writing-style-content-analytics-penprint)** — 写作风格学习与账号复盘 · PenPrint
- **[Sponsored Script & Brief Checker · BriefCheck](https://github.com/gifts1912/sponsored-script-brief-checker-briefcheck)** — 商单脚本检查与Brief核对 · BriefCheck
- **[Video to Notes & Lecture Notes · LectureTrace](https://github.com/gifts1912/video-to-notes-lecture-notes-course-summary-lecturetrace)** — 网课笔记与视频转讲义 · LectureTrace
- **[PDF, Word, Excel & PPT Viewer · DocPeek](https://github.com/gifts1912/pdf-word-excel-ppt-docx-wps-office-document-viewer-preview-docpeek)** — Office文档预览与PDF预览 · DocPeek
- **[Image Viewer & GIF Player · PixPeek](https://github.com/gifts1912/image-photo-viewer-gif-player-psd-raw-pixpeek)** — 图片查看器与动图播放 · PixPeek
- **[Video Player & Audio Player · PlayPeek](https://github.com/gifts1912/video-audio-music-media-player-preview-playpeek)** — 视频播放器与音乐播放器 · PlayPeek
- **[Excel Data Cleaning & Pivot · SheetForge](https://github.com/gifts1912/SheetForge)** — Excel表格数据清洗与数据透视表 · SheetForge
- **[API Contract Drift & OpenAPI Mock · PactPulse](https://github.com/gifts1912/PactPulse)** — 接口调试与前后端联调 · PactPulse
- **[AI Refactor & Regression Guard · KeepFix](https://github.com/gifts1912/code-refactoring-regression-guardrail-git-bug-fix-keepfix)** — AI代码重构防回归与Bug修复保护 · KeepFix
- **[Software Copyright & Source Code · CopyReg](https://github.com/gifts1912/software-copyright-ruanzhu-copyreg)** — 软著申请材料与软著源代码整理 · CopyReg
- **[Figma to Code & Design QA · MockMend](https://github.com/gifts1912/figma-to-code-design-qa-mockmend)** — 设计稿还原度检查与Figma转代码 · MockMend
- **[PDF Binder & Bookmarks · DossierKit](https://github.com/gifts1912/pdf-binder-bookmarks-dossierkit)** — 职称评审材料组卷与PDF合并 · DossierKit
- **[Grant Proposal & Checklist · GrantProof](https://github.com/gifts1912/grant-proposal-review-grantproof)** — 基金申请书检查与形式审查 · GrantProof
- **[Research Flowchart & PPTX · ResearchMap](https://github.com/gifts1912/research-flowchart-pptx-researchmap)** — 科研技术路线图与可编辑PPT · ResearchMap
- **[Manuscript Data & Excel Check · DataProof](https://github.com/gifts1912/manuscript-data-check-dataproof)** — 论文数据核对与表文一致性检查 · DataProof
- **[Grant Budget & Justification · GrantBudget](https://github.com/gifts1912/grant-budget-calculator-grantbudget)** — 科研经费预算与预算说明 · GrantBudget
- **[Grant Number & Funding Check · GrantTrack](https://github.com/gifts1912/grant-number-funding-check-granttrack)** — 基金号核对与科研成果核验 · GrantTrack
- **[Statistics Check & P-value Review · StatProof](https://github.com/gifts1912/p-value-statistics-check-statproof)** — 论文统计复核与p值复算 · StatProof
- **[Scheduled Task Monitor · RunWatch](https://github.com/gifts1912/runwatch)** — 定时任务巡检 · RunWatch
- **[Word Mail Merge · BatchDoc](https://github.com/gifts1912/batchdoc)** — Word 批量套打 · BatchDoc
- **[Disk Space Monitor · DiskRadar](https://github.com/gifts1912/diskradar)** — 磁盘空间监控 · DiskRadar
- **[Assignment Submission Tracker · CollectCheck](https://github.com/gifts1912/collectcheck)** — 作业收交统计 · CollectCheck
- **[Manuscript Revision Review · RevisionCheck](https://github.com/gifts1912/revisioncheck)** — 论文返修核查 · RevisionCheck
- **[MCP Configuration Audit · ToolScope](https://github.com/gifts1912/toolscope)** — MCP 工具配置诊断 · ToolScope
- **[Agent Approval Inbox · ActionInbox](https://github.com/gifts1912/actioninbox)** — 智能体审批收件箱 · ActionInbox
- **[Demo Video Maker & Screen Recorder · DemoRedo](https://github.com/gifts1912/product-demo-video-maker-screen-recorder-demoredo)** — 产品演示视频制作与自动录屏 · DemoRedo
- **[Citation Impact Report · CiteFolio](https://github.com/gifts1912/citation-impact-report-citefolio)** — 论文查引与引用报告 · 引证簿 CiteFolio
- **[Next Prompt & Tab Completion · PromptWake](https://github.com/gifts1912/next-prompt-prediction-tab-completion-promptwake)** — 提示词预测与Tab补全 · PromptWake
- **[Lab Reports & Word Templates · LabReport](https://github.com/gifts1912/labreport)** — 实验报告整理与Word模板回填 · LabReport
- **[Equation Numbers & References · FormulaCheck](https://github.com/gifts1912/formulacheck)** — 公式编号与交叉引用检查 · FormulaCheck
- **[Thesis Consistency & Abstracts · ThesisSync](https://github.com/gifts1912/thesissync)** — 论文一致性检查与中英文摘要核对 · ThesisSync
- **[Mermaid to PPT & SVG · FigureBridge](https://github.com/gifts1912/figurebridge)** — Mermaid转PPT与流程图 · FigureBridge
- **[Project Defense & Code Map · ProjectDefense](https://github.com/gifts1912/projectdefense)** — 毕业设计答辩与源码核对 · ProjectDefense
- **[Reviewer Replies & Revisions · TutorReply](https://github.com/gifts1912/tutorreply)** — 盲审意见回复与论文修改说明 · TutorReply
- **[Research Code Packaging · ReproPack](https://github.com/gifts1912/repropack)** — 数学建模提交与科研代码打包 · ReproPack

</details>
<!-- related-plugins:end -->


![试卷排版·ExamPress 真实界面演示](https://www.zhiyuanv.com/gifs/demo-exampress-zh.gif)

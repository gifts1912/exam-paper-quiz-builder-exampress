# 试卷排版与题库组卷 · ExamPress（`dsh-exam-paper-quiz-builder-exampress`）

在 DeepSeek Harness 里用自己的题库出卷。

- 读 Word 题库（.docx：题号“1．”开头、放在“一、选择题”这类大题标题下，可带【答案】【解析】【知识点】【难度】【分值】；公式和图片跟着题走）或 Excel 题库（.xlsx / .csv，每行一题）。
- 按题型、题量、分值、知识点和难度选题；题库凑不齐时说明差几道题、差多少分。
- 写出 A3 横向两栏 Word 试卷（密封线含学校/班级/姓名/考号，每栏“第 X 页 共 Y 页”，题号连续）、按题号对齐的答案页，以及这份卷子实际的双向细目表（.xlsx）；三份文件写完都回读核对。
- 右侧栏：对工作区里的题库打开组卷页面，填配比、组卷、下载三份文件；随包的示例题库（虚构题目）可一键体验。
- 模型可以调用随包的 `exampress read / build / tag-prepare / tag-apply` 命令。组卷和排版在本机完成，不把题目发给模型；只有给缺标注的题补知识点和难度时，才把这些题干交给你正在用的模型，且每条标注都要逐字引用题干、由插件核对。

安装：`dsh plugin --profile desktop add dsh-exam-paper-quiz-builder-exampress`（Web 版用 `--profile web`），然后重启 DeepSeek Harness。

主页：https://zhiyuanv.com/exampress.html

# Exam Paper Maker & Quiz Builder · ExamPress (`dsh-exam-paper-quiz-builder-exampress`)

Compose exam papers from your own question bank inside DeepSeek Harness.

- Reads a Word (.docx) bank — questions numbered 1．2．… under headings such as 一、选择题, with optional 【答案】【解析】【知识点】【难度】【分值】 tags; formulas and images move with the question — or an Excel (.xlsx / .csv) bank with one question per row.
- Picks questions by type, count, points, topic and difficulty; when the bank cannot meet the blueprint it says how many questions or points are missing.
- Writes an A3 landscape two-column Word paper with a binding line (school / class / name / number), page X of Y in each column and continuous numbering, an answer file aligned by question number, and the paper's two-way specification table (.xlsx). All three are read back and checked.
- Right sidebar: open a bank in the workspace, fill in the blueprint, compose, and download the three files. A bundled demo bank (made-up questions) shows the whole flow.
- The model can call the bundled `exampress read / build / tag-prepare / tag-apply` commands. Composing and layout run on your computer and do not send questions to a model; only tagging untagged questions sends those questions to the model you use, and every tag must quote the question verbatim.

Install: `dsh plugin --profile desktop add dsh-exam-paper-quiz-builder-exampress` (or `--profile web`), then restart DeepSeek Harness.

Homepage: https://zhiyuanv.com/exampress.html

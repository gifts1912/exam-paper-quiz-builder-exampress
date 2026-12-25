# Exam Paper Maker & Quiz Builder · ExamPress (`dsh-exam-paper-quiz-builder-exampress`)

Compose exam papers from your own question bank inside DeepSeek Harness.

- Reads an ordinary Word (.docx) exam paper as a question bank: typed or automatic numbering, answers after each question, collected at the end (1–5 BCADA, answer tables) or already filled in, passages shared by several questions, optional 【知识点】【难度】【分值】 tags; formulas (OMML, MathType) and images move with the question. Excel (.xlsx / .csv) banks have one question per row; sheets split by question type are all read.
- Works with teacher editions: answers typed into brackets or blanks, set in red or highlighted, ticked, or hidden are moved to the answer page and the paper shows a blank. Doubtful ones are left as they are and listed after composing. Not every way of marking an answer is recognised, and answers inside pictures or text boxes are not seen, so read the paper through before handing it out.
- Picks questions by type, count, points, topic and difficulty; when the bank cannot meet the blueprint it says how many questions or points are missing.
- Writes an A3 landscape two-column Word paper with a binding line (school / class / name / number), page X of Y in each column, continuous numbering and options set four, two or one to a line by their width, an answer file aligned by question number, and the paper's two-way specification table (.xlsx). All three are read back and checked.
- Right sidebar: open a bank in the workspace, fill in the blueprint, compose, and download the three files. A bundled demo bank (made-up questions) shows the whole flow.
- The model can call the bundled `exampress read / build / tag-prepare / tag-apply` commands. Composing and layout run on your computer and do not send questions to a model; only tagging untagged questions sends those questions to the model you use, and every tag must quote the question verbatim.

Install: `dsh plugin --profile desktop add dsh-exam-paper-quiz-builder-exampress` (or `--profile web`), then restart DeepSeek Harness.

Homepage: https://zhiyuanv.com/exampress.html

To open it without a file, click “+” in the right sidebar and pick the **ExamPress** card.

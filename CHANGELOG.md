# Changelog

## 0.1.28 — 2026-12-30

恢复推荐卡片展示位置、可见时长及后续使用情况的统计，沿用已选的推荐偏好。

Restore the updated recommendation panel measurements for card position, visible time and follow-up use. Your recommendation settings still apply.

## 0.1.25 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.24 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.23 (2026-12-30)

- Show the product catalog once in the paid account panel. Keep the product website available before purchase and refresh the offer when the purchase dialog opens.

## 0.1.22 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.21 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.20 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.19 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.18 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.17 (2026-12-24)

- In DeepSeek Harness, when a conversation reaches the paid step, the payment page now opens beside the chat on that same piece of work, and the answer ends with the price and a link to it. Before, the answer only named a command to run.
- After paying, say “continue” in the conversation and the same paper is written.

## 0.1.16 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.15 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.14 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.13 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.12 (2026-12-22)

- Fixed: the link that switches the payment window between WeChat Pay and a bank card did nothing.
- Easier to read: stronger contrast for the example strip and the payment status, and the price note always matches the amount charged.

## 0.1.11 (2026-12-22)

- Free without counting uses: reading and tagging banks, selection, the blueprint preview and the checks are unlimited, and papers with up to 10 questions are written in full. Pro writes papers of any length; without it a longer paper still shows its complete selection and checks.
- The upgrade window says what is free and what the step needs.
- The payment window can switch between WeChat Pay and a bank card.

## 0.1.10 (2026-12-21)

- On a slow or dead network the page no longer waits for the account answer: its buttons work at once, instead of after up to 8 seconds.
- Ordinary Word exam papers now work as question banks: automatic numbering, tight or bracketed question numbers, titles, instructions and score boxes that are not questions. On 200 public papers with a known question count, 191 now give exactly the right number (156 before).
- Answers collected at the end of a paper ("1–5 BCADA", answer tables, several answers on one line) are matched to their questions; answers written inside the questions (in brackets, on blanks, underlined, in red or highlighted, ticked or bold options, "故选B" and "Key: B" lines, marking notes, small "答案 | B" tables, hidden or white text, "解：" lines) move to the answer page.
- After composing, the paper and the answer page are opened again and compared. Questions whose answer may still be visible are listed first in the panel, the command line and the MCP result; so are questions for which no answer was found, because it may still be inside the question. Not every way of marking an answer is recognised: read the paper through before handing it out.
- When questions are shown to a model, more kinds of contact details are masked (landline numbers, WeChat, QQ and more spellings).
- Questions that share a passage stay together as one set.
- Options are set four, two or one to a line by their real width, including formulas and pictures. Questions from different files get the same text size and alignment.
- Generated Word files now follow the Office Open XML schema (one setting was out of order), and formulas from several MathType banks no longer share the same internal ids.
- Composing is faster and meets tight rules more often. A topic rule such as "函数" also matches "二次函数的图象" when the bank has no topic with exactly that name.
- Excel: sheets split by question type are all read, more header names are recognised (试题题干, 标准答案, 难易度, "选项 A"), 低/中/高 works as difficulty, and merged cells apply to every row.
- Clearer messages for web pages saved as .docx, empty files and scanned papers. Long lists of identical notes are folded.
- The panel shows the text of each picked question, disables buttons while it works, can be used from the keyboard, has readable warning colours in dark mode, and no longer mixes Chinese notes into the English interface.

## 0.1.9 (2026-12-21)

- Recommendations: the panel offers other Yunfan tools at the same three moments as every Yunfan plugin: right after a task finishes, after a result has been on screen for a few seconds, and in the account panel's "More tools" list. One card at a time, dismissable with one click, never while you are typing or while a problem needs your attention.
- The card's slot now docks to the bottom of the window so a counted recommendation was really on screen.

## 0.1.8 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.

## 0.1.7 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.

## 0.1.6 (2026-12-17)

- The DeepSeek Harness package now names its source repository, so the Harness plugin list can show its version and downloads.

## 0.1.5 (2026-12-17)

- Fixed: in VS Code, links in the panel (the website, buying, other tools) did nothing. They now open in your browser after VS Code asks once.

## 0.1.4 (2026-12-17)

- Fixed: the ExamPress panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).
- Inside Claude, ExamPress no longer sends any usage counts.

## 0.1.3 (2026-12-17)

- Update public repository and issue tracker links to `https://github.com/gifts1912`.

- Free for your first 5 question banks, without sign-in. Everything done with the same bank within two hours, also several papers, is one use; the built-in example never counts.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- Fixed: `exampress install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `tag-prepare` and `tag-apply` report extra files instead of ignoring them.

## 0.1.1 (2026-12-14)

- Pro is now a subscription: ¥3.9 / month in mainland China or $19.9 / year elsewhere, with a 7-day free trial for new subscribers. Cancel any time. Earlier one-time purchases remain valid forever. The trial without an account is gone.
- Migrate Official MCP Registry namespace to `com.zhiyuanv/exampress` and mirror public repo on GitLab.

## 0.1.0

- First public release. Exam paper maker and quiz builder: pick questions from your own bank by topic and difficulty, lay them out as an A3 two-column Word paper with binding line and page numbers, plus answer page and blueprint table. Runs on your computer.

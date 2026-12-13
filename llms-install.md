# Exam Paper Maker & Quiz Builder · ExamPress

Exam paper maker and quiz builder: pick questions from your own bank by topic and difficulty, lay them out as an A3 two-column Word paper with binding line and page numbers, plus answer page and blueprint table. Runs on your computer.

## MCP configuration

```json
{
  "mcpServers": {
    "exampress": {
      "command": "npx",
      "args": ["-y", "exam-paper-quiz-builder-exampress-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.

FROM node:24-alpine

WORKDIR /app

RUN npm install -g exam-paper-quiz-builder-exampress-mcp@latest

ENTRYPOINT ["exampress", "mcp"]

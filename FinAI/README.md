# FinAI

FinAI is planned as a Spring Boot service on JBoss EAP that connects the developer's IDE to the local model. The service has not been implemented yet.

This folder currently contains a chat page for the local Ollama server.

## Chat page

A single HTML file with no external libraries. The page does not load anything from the internet.

| File | Description |
|---|---|
| `chat/index.html` | Chat page |
| `chat/serve_chat.ps1` | Serves the page on `http://localhost:8011/` and opens the browser |
| `chat/start_chat.bat` | Runs `serve_chat.ps1` |

### Usage

1. Start Ollama and register a model. See [AI/README.md](../AI/README.md).
2. Run `chat\start_chat.bat`.

Do not open `index.html` directly from disk. Ollama rejects requests from `file://` pages.

### Limitations

- The conversation is kept in the page only and is lost on reload.
- Markdown in answers is shown as plain text.
- Tested with Microsoft Edge.

# FinVault: Offline Ollama Setup for Windows

Run a local coding model with Ollama on Windows, set up for offline use. Includes troubleshooting notes for Ollama and for Spring Boot 4 on JBoss EAP 8.1.

FinVault is a proof of concept for a local AI coding assistant on air-gapped networks that cannot reach the internet. The tools are unpacked from ZIP files into one project folder. No installer is used, and system environment variables are not changed.

The full write-ups, with commands, logs and test results, are on the [FinVault blog](https://finvault.tistory.com/category/treng).

## Contents

| Path | Description |
|---|---|
| [AI/README.md](AI/README.md) | Run a local DeepSeek Coder model with Ollama |
| [FinAI/README.md](FinAI/README.md) | Single-page chat client for the local model |
| [notes/ollama-model-not-found.md](notes/ollama-model-not-found.md) | Fix `pull model manifest: file does not exist` |
| [notes/articles.md](notes/articles.md) | List of all blog articles in English and Korean |

The Spring Boot WAR project (`FinVault`) will be added after it has been tested again on JBoss EAP 8.1.

## Quick start

1. Clone this repository or download it as a ZIP file.
2. Follow [AI/README.md](AI/README.md) to start Ollama and register the model.
3. Follow [FinAI/README.md](FinAI/README.md) to open the chat page.

## Tested with

| Item | Version |
|---|---|
| OS | Windows 11 Home |
| Ollama | 0.40.25 (ZIP) |
| Model | DeepSeek Coder 6.7B Instruct, GGUF, Q4_K_M |
| GPU | NVIDIA RTX 2060 SUPER, 8 GB |

The test PC was connected to the internet. The files have not been tested on a disconnected PC or on a CPU-only server.

## Troubleshooting articles

| Error or symptom | Article |
|---|---|
| `pull model manifest: file does not exist` | [Ollama Models Disappeared After Restart: Fix "pull model manifest: file does not exist" on Windows](https://finvault.tistory.com/24) |
| Ollama repeats the same text | [Why Ollama Keeps Repeating Itself: TEMPLATE and End Tokens](https://finvault.tistory.com/26) |
| The model recites its system prompt | [Why Ollama Reads Its System Prompt Aloud: Shortening Long Instructions](https://finvault.tistory.com/28) |
| `LoggerFactory is not a Logback LoggerContext` | [LoggerFactory Is Not a Logback LoggerContext: Spring Boot 4 WAR on JBoss EAP 8.1](https://finvault.tistory.com/18) |
| `No Spring WebApplicationInitializer types detected` | [No Spring WebApplicationInitializer Types Detected: Missing spring-web in a Spring Boot 4 WAR](https://finvault.tistory.com/19) |

## Full series

1. [Building an Air-Gapped Enterprise Dev Environment: Spring Boot 4, JBoss EAP 8.1 and Local AI](https://finvault.tistory.com/14)
2. [How to Install JDK 21 and JBoss EAP 8.1 from ZIP on Windows Without Environment Variables](https://finvault.tistory.com/15)
3. [JBoss EAP 8.1 Configuration on Windows: JAVA_HOME, Startup Check and Admin User](https://finvault.tistory.com/16)
4. [Connecting Spring Tool Suite (STS) 5.1.1 to JBoss EAP 8.1 with Gradle and JDK 21](https://finvault.tistory.com/17)
5. [LoggerFactory Is Not a Logback LoggerContext: Spring Boot 4 WAR on JBoss EAP 8.1](https://finvault.tistory.com/18)
6. [No Spring WebApplicationInitializer Types Detected: Missing spring-web in a Spring Boot 4 WAR](https://finvault.tistory.com/19)
7. [Automate JBoss EAP 8.1 Deployment with a Gradle Script](https://finvault.tistory.com/20) (see the known issue below)
8. [On-Premises AI Architecture for Air-Gapped Financial Networks: Ollama to mTLS](https://finvault.tistory.com/21)
9. [How to Install Ollama Offline in an Air-Gapped Environment (GGUF + Modelfile)](https://finvault.tistory.com/22)
10. [Ollama Models Disappeared After Restart: Fix "pull model manifest: file does not exist" on Windows](https://finvault.tistory.com/24)
11. [Why Ollama Keeps Repeating Itself: TEMPLATE and End Tokens](https://finvault.tistory.com/26)
12. [Why Ollama Reads Its System Prompt Aloud: Shortening Long Instructions](https://finvault.tistory.com/28)

Korean versions: [notes/articles.md](notes/articles.md#korean)

## Known issues

- The Gradle script in article 7 can report a successful backup even when the backup failed, and then overwrite the existing WAR. Back up the WAR yourself before using it. A corrected script will be published after testing on JBoss EAP 8.1.
- Table 7 in article 11 compares setups that differ in both the chat template and the system prompt, so it does not show which change had the effect. Article 12 does not separate the length of the system prompt from its content, so length alone is not proven to be the cause. A follow-up article is planned.

## Roadmap

- [x] Spring Boot 4.0.5 WAR on JBoss EAP 8.1 (articles only)
- [x] Ollama with a local GGUF model
- [x] Chat page
- [ ] VS Code integration with Continue
- [ ] Spring Boot service between the IDE and Ollama
- [ ] Search over internal documents (RAG)
- [ ] GitLab and Jenkins pipeline

## Contributing

Bug reports and corrections are welcome. Please open an [issue](https://github.com/finvaultlabs/finvault/issues).

## License

[Apache License 2.0](LICENSE). Ollama and the model are not included and have their own licenses.

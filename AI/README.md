# Local model with Ollama

Runs DeepSeek Coder 6.7B Instruct on Windows with Ollama, without an installer and without changing system environment variables.

## Files

| File | Description |
|---|---|
| `start_ollama.bat` | Starts the Ollama server on `127.0.0.1:11434` |
| `Modelfile` | Model parameters, system prompt and chat template |

## Requirements

- Ollama for Windows, ZIP version (`ollama-windows-amd64.zip`): [releases](https://github.com/ollama/ollama/releases)
- `deepseek-coder-6.7b-instruct.Q4_K_M.gguf` (about 4 GB): [TheBloke/deepseek-coder-6.7B-instruct-GGUF](https://huggingface.co/TheBloke/deepseek-coder-6.7B-instruct-GGUF)
- About 9 GB of free disk space for the model. Ollama can store its own copy of the GGUF file.

SHA-256 of the GGUF file used for testing:

```text
92da6238854f2fa902d8b2ad79d548536af1d3ab06821f323bd5bbcea2013276
```

To check your copy, run this in the `AI` folder:

```bat
certutil -hashfile models\deepseek-coder-6.7b-instruct.Q4_K_M.gguf SHA256
```

For an offline machine, download both files on another PC and copy them over.

## Setup

If Ollama is already running on this PC, quit it from the system tray first.

1. Extract the whole Ollama ZIP into `AI\ollama`. The `lib` folder is required.
2. Put the GGUF file in `AI\models`.

```text
AI
|-- Modelfile
|-- start_ollama.bat
|-- models
|   `-- deepseek-coder-6.7b-instruct.Q4_K_M.gguf
`-- ollama
    |-- ollama.exe
    `-- lib
```

3. Run `start_ollama.bat` and leave the window open.
4. Open another Command Prompt in the `AI` folder and register the model:

```bat
ollama\ollama.exe create finai -f Modelfile
ollama\ollama.exe run finai
```

`create` should end with `success`. Type `/bye` to leave the chat.

Start the server before running `create`. The server decides where the model is stored. See [model not found](../notes/ollama-model-not-found.md).

## Notes

- The server accepts connections from this PC only.
- The server keeps its key in `AI\home`. The folder contains a private key, so do not commit it. It is listed in `.gitignore`.
- The `ollama` command may create a `.ollama` folder in your user profile.
- `num_ctx` is 6144. Longer input is cut without an error, and the model may then give a wrong answer.
- On the test GPU, `ollama ps` showed `100% GPU` with this setting.
- Answers can be wrong. Review generated code before using it.

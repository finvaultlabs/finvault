# Ollama on Windows: `pull model manifest: file does not exist` after restart

Ollama models disappeared and `ollama list` is empty after the server is restarted, even though the model was registered successfully.

Tested on Windows 11 with Ollama 0.40.25 (ZIP).

The commands below are for Command Prompt. In PowerShell, `set` does not change environment variables. Use this instead:

```powershell
$env:OLLAMA_MODELS = "C:\ollama\models"
```

## Symptom

`ollama create` prints `success` and `ollama list` shows the model. After a restart, the list is empty and `ollama run` fails:

```text
C:\> ollama run finai
Error: pull model manifest: file does not exist
```

The message mentions `pull` because `ollama run` tries to download a model that the server does not have.

The same error appears when the model name is misspelled or does not exist in the Ollama library. If `ollama list` still shows your model, check the name first.

## Cause

Models are stored by the server process, not by the `ollama create` command. `OLLAMA_MODELS` must be set for the server process.

Setting it in another Command Prompt has no effect on a server that is already running:

```bat
rem The running server ignores this value.
set OLLAMA_MODELS=C:\ollama\models
ollama create finai -f Modelfile
```

The model is then saved in the folder the running server uses, which is `%USERPROFILE%\.ollama\models` by default. A server started later with a different `OLLAMA_MODELS` does not see it.

Each combination was tested three times:

| `OLLAMA_MODELS` set for the server | Set in the client window | Model saved in |
|---|---|---|
| No | No | User folder |
| No | Yes | User folder |
| Yes | No | Specified folder |
| Yes | Yes | Specified folder |

`ollama create` reported success in all cases.

## Check

Find running servers:

```bat
netstat -ano | findstr :11434
tasklist | findstr /i ollama
```

A line whose foreign address ends with `:0` is a listening server.

Check which folder contains the model. Replace the second path with your own:

```bat
dir "%USERPROFILE%\.ollama\models\blobs"
dir "C:\ollama\models\blobs"
```

If the large file is in the user folder, the model was registered by a server without `OLLAMA_MODELS`.

## Fix

### Option 1: Register the model again

1. Stop every Ollama server, including the one in the system tray.
2. Start the server with the variable set in the same window:

```bat
set "OLLAMA_MODELS=C:\ollama\models"
ollama serve
```

The variable is lost when the window is closed. Set it every time you start the server, or use the script below.

3. In another window, register the model:

```bat
ollama create finai -f Modelfile
```

[start_ollama.bat](../AI/start_ollama.bat) sets the variable and starts the server in one step.

### Option 2: Copy the existing models

1. Stop every Ollama server.
2. Copy the whole `models` folder:

```bat
robocopy "%USERPROFILE%\.ollama\models" "C:\ollama\models" /E
```

3. Start the server with `OLLAMA_MODELS` set to the new folder and run `ollama list`.
4. Delete the old folder only after the model works.

Do not copy only the `blobs` folder. Without the manifests, the model is not listed. The server also deletes unreferenced blobs that are more than one hour old when it starts.

### If you use the Ollama desktop app

Set the folder in the app under Settings > Model location, then quit Ollama from the system tray and start it again. In Ollama 0.40.25, a folder saved in the app settings takes priority over `OLLAMA_MODELS`. See [ollama/ollama#17374](https://github.com/ollama/ollama/issues/17374). This was not tested here.

## Two servers on the same port

If one server listens on `127.0.0.1:11434` and another on `0.0.0.0:11434`, both can start without a port error on Windows. The client may then reach a different server than expected. Use the `netstat` command above to check for this.

## More details

The full investigation, with logs and references to the Ollama source code: [Ollama Models Disappeared After Restart](https://finvault.tistory.com/24)

# RIVO AI 0.3 — Local AI + Device Lab

RIVO AI is an Electron + React desktop assistant. Its default model is **Qwen3 8B** through Ollama. Chat runs locally on the user's PC; no cloud account or paid API key is required.

## First launch

1. Install RIVO AI on Windows 10/11 (64-bit).
2. If Ollama is missing, open **Device Lab → Download & install Ollama** and complete the official Ollama installer.
3. Restart RIVO AI.
4. RIVO starts the local Ollama service and downloads `qwen3:8b` automatically if it is not already installed. The model is several GB, so the first download takes time and requires an internet connection.
5. Once the model is ready, chat works locally. Later launches reuse the downloaded model.

The app uses `http://127.0.0.1:11434` and keeps the model loaded for up to 24 hours while Ollama is running.

## Device Lab

- PC diagnostics: Windows version, CPU, memory, GPU name, disk free space, Windows Defender status, firewall profile status, and high-memory processes.
- Network diagnostics: active local network interfaces, default gateway, DNS lookup, internet reachability, and locally listening TCP ports.
- Results can be sent to the local RIVO model for explanation and recommendations.

All diagnostics are read-only. The network scan checks the user's own computer and its configured network connection; it does not scan public IP ranges or other people's devices. RIVO does not silently change Windows settings or repair issues without explicit approval.

## Requirements

- Windows 10/11 x64
- 16 GB RAM recommended
- NVIDIA GPU with 8 GB VRAM recommended for Qwen3 8B, but Ollama may use CPU/RAM when needed
- Internet connection for initial Ollama installer and model download
- Several GB of free disk space for the model

## Development

```bash
npm install
npm run dev
```

## Windows installer

```bash
npm run dist:win
```

The installer is written to `release/`.

## Notes

- `qwen3:8b` is a quantized Ollama model download; performance depends on hardware and Ollama's GPU offload.
- The installer for Ollama is downloaded from the official `ollama.com` domain and opened for the user to approve and complete.
- The app does not include Ollama or the model inside its installer; it downloads them on first setup to keep the RIVO installer smaller.

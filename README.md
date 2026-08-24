# Pocket TTS - Portable (Optimized for Windows)

<img width="1446" height="622" alt="pocket-tts-logo-v2-transparent" src="https://github.com/user-attachments/assets/637b5ed6-831f-4023-9b4c-741be21ab238" />

A lightweight, portable, and ultra-fast text-to-speech (TTS) application optimized for Windows and local generation.
This project is an optimized fork of Kyutai's Pocket TTS.

---

## 🇧🇷 Leia-me em Português (Portuguese Version)

Este é um sistema Text-to-Speech projetado para ser 100% **Plug and Play** e extremamente rápido, otimizado para GPUs NVIDIA (como a RTX 3070) com fallback automático para CPU. 

### 🚀 Instalação e Uso (Um Clique)
Você **não precisa** entender de programação ou instalar Python manualmente.
Basta dar dois cliques no arquivo **`Start_TTS.bat`**.

O script irá automaticamente:
1. Verificar se você tem conexão com a internet.
2. Baixar o motor portátil (`uv`) se não estiver instalado.
3. Isolar o ambiente de Python (nada será modificado no seu Windows).
4. Detectar seu hardware (identificar se você tem placa de vídeo NVIDIA ou apenas CPU).
5. Instalar todas as dependências necessárias e aceleradores (PyTorch CUDA, se suportado).
6. Abrir a Interface Web interativa automaticamente no seu navegador.

![UI Preview](image.png)

### 🌟 Novidades desta Versão (Otimizações)
* **Presets de Performance na Web UI:** Escolha entre *Balanced*, *High Quality* ou *Fast*. Ideal para quem não quer ficar lidando com configurações técnicas.
* **Aceleração Automática:** Transição de VRAM muito menor, utilizando Mixed Precision (`torch.autocast()`) nativo no PyTorch 2.5+.
* **Velocidade Bruta:** Substituição do código original por chamadas diretas com `torch.inference_mode()` (ganhos consideráveis de renderização).
* **Pre-processamento Nativo de PT-BR:** Resolvemos o problema dos modelos TTS internacionais com números! Agora você pode digitar "R$ 1.500" ou "10.000", e o modelo irá pronunciar perfeitamente "mil e quinhentos reais" e "dez mil" ao invés de pular as palavras.
* **Proteção contra Crashes (OOM Guard):** Se a sua placa de vídeo ficar sem memória, o sistema não desaba; a interface intercepta e sugere baixar a qualidade.

---

## 🇺🇸 Readme in English (English Version)

This is a Text-to-Speech system designed to be 100% **Plug and Play** and extremely fast, optimized for NVIDIA GPUs (like RTX 3070) with automatic CPU fallback.

### 🚀 1-Click Installation & Usage
You **do not need** to know programming or install Python manually.
Simply double-click the **`Start_TTS.bat`** file.

The script will automatically:
1. Check your internet connection.
2. Download the portable environment engine (`uv`) if missing.
3. Create an isolated Python environment (it will download a portable Python version automatically without polluting your Windows registry).
4. Detect your hardware (identify if you have an NVIDIA GPU or just CPU).
5. Install all dependencies and accelerators (PyTorch CUDA, if supported).
6. Automatically open the Web UI in your default browser.

![UI Preview](image.png)

### 🌟 New in this Version (Optimizations)
* **Performance Presets in Web UI:** Choose between *Balanced*, *High Quality*, or *Fast*. No need to tweak complex parameters.
* **Automatic Acceleration:** Dramatically reduced VRAM usage by utilizing Native Mixed Precision (`torch.autocast()`) on PyTorch 2.5+.
* **Raw Speed:** Modernized model generation calls with `torch.inference_mode()` (substantial rendering gains over legacy `no_grad`).
* **PT-BR Native Pre-processing:** Fixes international TTS struggles with Portuguese numbers! "R$ 1.500" or "10.000" are now properly parsed into natural text for perfect generation.
* **OOM Crash Protection:** If your graphics card runs out of memory, the system intercepts the error and elegantly suggests lowering the quality rather than crashing the server.

---

## Technical Details / Advanced
* **Model Weights:** Automatically downloaded on the first run to a local Hugging Face cache.
* **Voices/Cloning:** A clean `.wav` file is all you need to clone any voice (max 10 seconds).
* **Architecture:** Uses the `FlowLM` and `Mimi` audio codecs from the original Kyutai-labs release.

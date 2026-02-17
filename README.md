# 🎤 语音输入工具 (Voice Input for macOS)

一个简单的 macOS 语音转文字工具，按 Enter 键结束录音，自动转录并复制到剪贴板。

![Demo](demo.gif)

## ✨ 特性

- 🚀 **本地运行** - 使用 Whisper.cpp，无需联网，隐私安全
- 🇨🇳 **中文支持** - 专门优化中文语音识别
- ⚡ **速度快** - Apple Silicon 原生支持，转录约 1-2 秒
- 🎯 **简单易用** - 双击启动，说话，按 Enter，粘贴

## 📋 要求

- macOS (Apple Silicon 或 Intel)
- Homebrew

## 🔧 安装

```bash
# 1. 安装依赖
brew install ffmpeg whisper-cpp

# 2. 克隆项目
git clone https://github.com/你的用户名/voice-input.git
cd voice-input

# 3. 下载模型 (首次运行)
mkdir -p models
cd models
curl -L -O https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin
cd ..

# 4. 运行
./voice-input.command
```

## 🎮 使用方法

1. 双击 `voice-input.command`
2. 对着麦克风说话
3. 按 **Enter** 结束录音
4. 等待转录完成
5. 按 **⌘V** 粘贴

## 🔊 音频设备

默认使用 AirPods Pro (`:4`)。查看你的设备：

```bash
ffmpeg -f avfoundation -list_devices true -i ""
```

然后修改脚本中的 `:4` 为你的设备编号。

## 📦 模型选择

| 模型 | 大小 | 速度 | 准确度 |
|------|------|------|--------|
| tiny | 75MB | 最快 | 一般 |
| base | 142MB | 快 | 较好 |
| **small** | **465MB** | **中等** | **好** |
| medium | 1.5GB | 慢 | 很好 |
| large | 3GB | 最慢 | 最好 |

下载其他模型：
```bash
cd models
# medium 模型
curl -L -O https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-medium.bin
```

## 🛠️ 技术栈

- [ffmpeg](https://ffmpeg.org/) - 音频录制
- [whisper.cpp](https://github.com/ggerganov/whisper.cpp) - OpenAI Whisper 的 C++ 移植
- Apple AVFoundation - 音频输入

## 📄 许可证

MIT License

## 🙏 致谢

- [OpenAI Whisper](https://github.com/openai/whisper)
- [whisper.cpp](https://github.com/ggerganov/whisper.cpp)

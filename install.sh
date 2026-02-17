#!/bin/bash
# 安装脚本

echo "🔧 安装依赖..."
brew install ffmpeg whisper-cpp

echo "📥 下载模型..."
mkdir -p models
if [[ ! -f models/ggml-small.bin ]]; then
    cd models
    curl -L -O https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin
    cd ..
fi

echo "✅ 安装完成！"
echo ""
echo "运行方式："
echo "  ./voice-input.command"

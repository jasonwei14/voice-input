#!/bin/bash
# 语音输入工具 - 说话后按 Enter 结束，自动转录并复制到剪贴板

cd "$(dirname "$0")"

echo "🎤 说话...说完按 Enter 结束"
echo ""

# 录音，最长60秒，使用 AirPods Pro (:4)
ffmpeg -f avfoundation -i ":4" -t 60 -ar 16000 -ac 1 -y /tmp/voice.wav -loglevel quiet &
PID=$!

# 等待按 Enter
read -s

# 停止录音
kill $PID 2>/dev/null
wait $PID 2>/dev/null

echo "⏳ 转录中..."
whisper-cli -m models/ggml-small.bin -f /tmp/voice.wav -l zh -otxt -of /tmp/voice -np 2>/dev/null

TEXT=$(cat /tmp/voice.txt 2>/dev/null | tr -d '\n' | sed 's/\[[^]]*\]//g' | sed 's/^ *//;s/ *$//')

if [[ -n "$TEXT" ]]; then
    echo ""
    echo "✅ $TEXT"
    echo ""
    echo -n "$TEXT" | pbcopy
    echo "已复制到剪贴板，按 ⌘V 粘贴"
else
    echo "❌ 没有识别到语音"
fi

rm -f /tmp/voice.wav /tmp/voice.txt

# 关闭 Terminal
osascript -e 'tell application "Terminal" to close front window' &

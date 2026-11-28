#!/usr/bin/env bash
# تشغيل عامل المودل مع إعادة تشغيل تلقائية لو وقع
# مكانه الافتراضي ~/online-job/moodle-worker (غيّره بمتغير MOODLE_DIR إذا بمكان تاني)
DIR="${MOODLE_DIR:-$HOME/online-job/moodle-worker}"
cd "$DIR" || { echo "❌ ما لقيت عامل المودل بـ $DIR"; exit 1; }
termux-wake-lock 2>/dev/null
while true; do
  node index.js
  code=$?
  if [ $code -eq 0 ]; then
    echo "🛑 عامل المودل اتوقف."
    break
  fi
  echo "⚠️ عامل المودل وقع (كود $code) — إعادة تشغيل بعد 10 ثواني... (CTRL+C للإيقاف)"
  sleep 10
done

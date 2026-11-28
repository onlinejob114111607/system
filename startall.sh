#!/usr/bin/env bash
# تشغيل العمّال بالخلفية (الواتساب، تيليجرام، والمودل إذا موجود)، كل واحد بنافذة tmux لحاله
DIR="$(cd "$(dirname "$0")" && pwd)"
termux-wake-lock 2>/dev/null
if [ ! -f "$DIR/worker/serviceAccount.json" ] && [ ! -f "$DIR/worker/supabase.json" ]; then
  echo "❌ حط ملف serviceAccount.json (Firebase) أو supabase.json (Supabase) بمجلد worker أول"
  exit 1
fi
tmux kill-session -t wa 2>/dev/null
tmux kill-session -t tg 2>/dev/null
tmux new-session -d -s wa "bash $DIR/worker/run-wa.sh"
tmux new-session -d -s tg "bash $DIR/worker/run-tg.sh"
MDIR="${MOODLE_DIR:-$HOME/online-job/moodle-worker}"
tmux kill-session -t moodle 2>/dev/null
if [ -f "$MDIR/index.js" ] && [ -f "$MDIR/.env" ]; then
  tmux new-session -d -s moodle "bash $DIR/run-moodle.sh"
  MOODLE=1
fi
echo "✅ العمّال شغالين بالخلفية: الواتساب، تيليجرام${MOODLE:+، المودل}"
[ -z "$MOODLE" ] && echo "ℹ️ عامل المودل مش مثبّت بـ $MDIR (أو ناقصه ملف .env) — ما اشتغل"
echo "لمشاهدة عامل الواتساب:   tmux attach -t wa"
echo "لمشاهدة عامل تيليجرام:   tmux attach -t tg"
[ -n "$MOODLE" ] && echo "لمشاهدة عامل المودل:     tmux attach -t moodle"
echo "للرجوع بدون ما توقفه:    CTRL ثم b ثم d"
echo "لإيقاف الكل:              ./stopall.sh"

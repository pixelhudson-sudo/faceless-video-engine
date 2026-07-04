#!/bin/bash
# seedance.sh — generate a Seedance 2.0 video via BytePlus ModelArk
#
# Part of the Faceless Video Engine learning project. Your API key lives in
# the .env file at the project root (see SETUP/03-get-your-api-key.md).
#
# Verified 2026-07-03 against BytePlus ModelArk docs (docs.byteplus.com/en/docs/ModelArk/1520757):
#   - Endpoint: POST https://ark.ap-southeast.bytepluses.com/api/v3/contents/generations/tasks
#   - Auth: "Authorization: Bearer $ARK_API_KEY"
#   - Model IDs: dreamina-seedance-2-0-fast-260128 (fast), dreamina-seedance-2-0-260128 (standard)
#   - resolution/duration are TOP-LEVEL JSON fields
#   - Poll: GET .../tasks/{id}, status in {queued,running,succeeded,failed,expired,cancelled},
#     video URL at content.video_url (BytePlus deletes it after 24h — script downloads immediately)
#
# TODO(verify): not independently confirmed against live docs — check before heavy reliance:
#   - Exact key name for image-to-video input inside the content array (assumed "image_url"
#     as {"type":"image_url","image_url":{"url":...}})
#   - Whether "ratio" is required alongside resolution
#   - Exact allowed duration values/range per model tier
#
# Usage:
#   bash engine/scripts/seedance.sh --prompt "text" [--image <path-or-url>] [--duration 5]
#        [--res 720p] [--model fast|standard] [--slug name] [--dry-run] [--ledger-test]
#
# Env:
#   LEDGER_FILE   override path to cost-ledger.md (for testing)

set -u

REPO="$(cd "$(dirname "$0")/../.." && pwd)"
ENV_FILE="$REPO/.env"
OUT_DIR="$REPO/engine/output/videos"
LEDGER_FILE="${LEDGER_FILE:-$REPO/engine/output/cost-ledger.md}"
ENDPOINT="https://ark.ap-southeast.bytepluses.com/api/v3/contents/generations/tasks"
MONTHLY_CAP=10

PROMPT=""
IMAGE=""
DURATION=5
RES="720p"
MODEL="fast"
SLUG=""
DRY_RUN=0
LEDGER_TEST=0

while [ $# -gt 0 ]; do
  case "$1" in
    --prompt) PROMPT="$2"; shift 2 ;;
    --image) IMAGE="$2"; shift 2 ;;
    --duration) DURATION="$2"; shift 2 ;;
    --res) RES="$2"; shift 2 ;;
    --model) MODEL="$2"; shift 2 ;;
    --slug) SLUG="$2"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    --ledger-test) LEDGER_TEST=1; shift ;;
    *) echo "FAIL: unknown arg $1"; exit 1 ;;
  esac
done

if [ -z "$PROMPT" ]; then
  echo "FAIL: --prompt is required"
  exit 1
fi

case "$RES" in
  480p) W=864; H=480 ;;
  720p) W=1280; H=720 ;;
  1080p) W=1920; H=1080 ;;
  *) echo "FAIL: --res must be 480p|720p|1080p (got: $RES)"; exit 1 ;;
esac

case "$MODEL" in
  fast) MODEL_ID="dreamina-seedance-2-0-fast-260128"; PRICE_PER_M=3.30 ;;
  standard) MODEL_ID="dreamina-seedance-2-0-260128"; PRICE_PER_M=4.30 ;;
  *) echo "FAIL: --model must be fast|standard (got: $MODEL)"; exit 1 ;;
esac

# derive slug from prompt if not given
if [ -z "$SLUG" ]; then
  SLUG="$(echo "$PROMPT" | tr '[:upper:]' '[:lower:]' | tr -c 'a-z0-9' ' ' | tr -s ' ' | cut -d' ' -f1-4 | tr ' ' '-')"
  [ -z "$SLUG" ] && SLUG="clip"
fi

echo "OK: parsed args — model=$MODEL_ID res=${W}x${H} duration=${DURATION}s slug=$SLUG"

# ---- build image content (optional) ----
IMAGE_URL_JSON=""
if [ -n "$IMAGE" ]; then
  case "$IMAGE" in
    http://*|https://*)
      IMAGE_URL_JSON="$IMAGE"
      echo "OK: image is a remote URL, passing through"
      ;;
    *)
      if [ ! -f "$IMAGE" ]; then
        echo "FAIL: image path not found: $IMAGE"
        exit 1
      fi
      case "$IMAGE" in
        *.png) MIME="image/png" ;;
        *.jpg|*.jpeg) MIME="image/jpeg" ;;
        *.webp) MIME="image/webp" ;;
        *.gif) MIME="image/gif" ;;
        *) MIME="image/jpeg" ;;
      esac
      B64="$(base64 -i "$IMAGE" | tr -d '\n')"
      IMAGE_URL_JSON="data:${MIME};base64,${B64}"
      echo "OK: image encoded as base64 data URL ($(echo -n "$B64" | wc -c | tr -d ' ') chars)"
      ;;
  esac
fi

# ---- build request JSON via python3 (safe escaping) ----
REQUEST_JSON="$(python3 - "$PROMPT" "$MODEL_ID" "$RES" "$DURATION" "$IMAGE_URL_JSON" <<'PYEOF'
import json, sys

prompt, model_id, res, duration, image_url = sys.argv[1:6]

content = [{"type": "text", "text": prompt}]
if image_url:
    content.append({"type": "image_url", "image_url": {"url": image_url}})

payload = {
    "model": model_id,
    "content": content,
    "resolution": res,
    "duration": int(duration),
}
print(json.dumps(payload))
PYEOF
)"

if [ $? -ne 0 ] || [ -z "$REQUEST_JSON" ]; then
  echo "FAIL: could not build request JSON"
  exit 1
fi

if [ "$DRY_RUN" -eq 1 ]; then
  echo "OK: dry-run — request JSON below, no API call made, no money spent"
  echo "$REQUEST_JSON"
  exit 0
fi

# ---- cost calc ----
# tokens = W*H*24*secs/1024 ; cost = tokens/1e6 * price_per_M
COST="$(python3 -c "
w, h, secs, price = $W, $H, $DURATION, $PRICE_PER_M
tokens = w * h * 24 * float(secs) / 1024
cost = tokens / 1_000_000 * price
print(f'{cost:.4f}')
")"

append_ledger_and_warn() {
  local date_slug row month_prefix month_sum
  date_slug="$(date +%y%m%d)"
  mkdir -p "$(dirname "$LEDGER_FILE")"
  if [ ! -f "$LEDGER_FILE" ]; then
    printf '# Video cost ledger\n\n| date | slug | model | res | secs | cost |\n|------|------|-------|-----|------|------|\n' > "$LEDGER_FILE"
    echo "OK: created ledger at $LEDGER_FILE"
  fi
  row="| $date_slug | $SLUG | $MODEL_ID | $RES | $DURATION | \$$COST |"
  echo "$row" >> "$LEDGER_FILE"
  echo "OK: ledger row appended — $row"

  month_prefix="$(date +%y%m)"
  month_sum="$(python3 -c "
import re
prefix = '$month_prefix'
total = 0.0
with open('$LEDGER_FILE') as f:
    for line in f:
        parts = [p.strip() for p in line.strip().split('|')]
        if len(parts) < 7:
            continue
        d = parts[1]
        if not d.startswith(prefix):
            continue
        m = re.search(r'[\d.]+', parts[6])
        if m:
            total += float(m.group())
print(f'{total:.2f}')
")"
  echo "OK: month-to-date video spend \$$month_sum"
  if python3 -c "exit(0 if float('$month_sum') > $MONTHLY_CAP else 1)"; then
    echo "WARN: month-to-date video spend \$$month_sum exceeds \$$MONTHLY_CAP cap"
  fi
}

if [ "$LEDGER_TEST" -eq 1 ]; then
  echo "OK: --ledger-test — skipping API call, exercising ledger/warn path only"
  append_ledger_and_warn
  exit 0
fi

# ---- API key from project .env ----
if [ ! -f "$ENV_FILE" ]; then
  echo "FAIL: no .env file found at project root."
  echo "      Your API key goes there — see SETUP/03-get-your-api-key.md (Lesson 7)."
  exit 1
fi
ARK_API_KEY="$(grep '^ARK_API_KEY=' "$ENV_FILE" | head -1 | cut -d= -f2-)"
if [ -z "$ARK_API_KEY" ]; then
  echo "FAIL: .env exists but has no ARK_API_KEY line."
  echo "      It should contain exactly one line like: ARK_API_KEY=your-key-here"
  exit 1
fi
echo "OK: API key loaded from .env"

# ---- create task ----
CREATE_RESP="$(curl -sS -X POST "$ENDPOINT" \
  -H "Authorization: Bearer $ARK_API_KEY" \
  -H "Content-Type: application/json" \
  -d "$REQUEST_JSON")"

TASK_ID="$(echo "$CREATE_RESP" | python3 -c "import json,sys; d=json.load(sys.stdin); print(d.get('id',''))" 2>/dev/null)"
if [ -z "$TASK_ID" ]; then
  echo "FAIL: could not create task — response: $CREATE_RESP"
  exit 1
fi
echo "OK: task created — id=$TASK_ID"

# ---- poll ----
STATUS=""
VIDEO_URL=""
ELAPSED=0
TIMEOUT=600
while [ "$ELAPSED" -lt "$TIMEOUT" ]; do
  sleep 5
  ELAPSED=$((ELAPSED + 5))
  POLL_RESP="$(curl -sS "$ENDPOINT/$TASK_ID" -H "Authorization: Bearer $ARK_API_KEY")"
  STATUS="$(echo "$POLL_RESP" | python3 -c "import json,sys; d=json.load(sys.stdin); print(d.get('status',''))" 2>/dev/null)"
  echo "OK: poll ${ELAPSED}s — status=$STATUS"
  if [ "$STATUS" = "succeeded" ]; then
    VIDEO_URL="$(echo "$POLL_RESP" | python3 -c "import json,sys; d=json.load(sys.stdin); print(d.get('content',{}).get('video_url',''))" 2>/dev/null)"
    break
  elif [ "$STATUS" = "failed" ] || [ "$STATUS" = "expired" ] || [ "$STATUS" = "cancelled" ]; then
    echo "FAIL: task $STATUS — response: $POLL_RESP"
    exit 1
  fi
done

if [ -z "$VIDEO_URL" ]; then
  echo "FAIL: task did not succeed within ${TIMEOUT}s (last status: $STATUS)"
  exit 1
fi
echo "OK: video ready — $VIDEO_URL"

# ---- download ----
mkdir -p "$OUT_DIR"
OUT_FILE="$OUT_DIR/$(date +%y%m%d)-$SLUG.mp4"
if ! curl -sS -o "$OUT_FILE" "$VIDEO_URL"; then
  echo "FAIL: download failed"
  exit 1
fi
echo "OK: downloaded to $OUT_FILE"

# ---- ledger + cost cap ----
append_ledger_and_warn

echo "OK: done — $OUT_FILE"

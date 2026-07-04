#!/bin/bash
# seedream.sh — generate an image via BytePlus ModelArk (Seedream)
#
# Part of the Faceless Video Engine learning project. Your API key lives in
# the .env file at the project root (see SETUP/03-get-your-api-key.md).
#
# TODO(verify): endpoint shape assumed from ModelArk image-generation docs pattern,
# not yet confirmed against a live call — CHECK ON FIRST REAL RUN:
#   - Endpoint assumed: POST https://ark.ap-southeast.bytepluses.com/api/v3/images/generations
#   - Model ID assumed: seedream-4-0-250828 (check your ModelArk console for the exact
#     ID enabled on your account; pass --model-id to override)
#   - Response assumed: {"data":[{"url": "..."}]} with response_format=url
#   - Allowed sizes: portrait 1080x1920 assumed OK for Reels/Shorts — verify
#
# Usage:
#   bash engine/scripts/seedream.sh --prompt "text" [--size 1080x1920]
#        [--model-id <ark-model-id>] [--slug name] [--dry-run]

set -u

REPO="$(cd "$(dirname "$0")/../.." && pwd)"
ENV_FILE="$REPO/.env"
OUT_DIR="$REPO/engine/output/images"
ENDPOINT="https://ark.ap-southeast.bytepluses.com/api/v3/images/generations"

PROMPT=""
SIZE="1080x1920"
MODEL_ID="seedream-4-0-250828"
SLUG=""
DRY_RUN=0

while [ $# -gt 0 ]; do
  case "$1" in
    --prompt) PROMPT="$2"; shift 2 ;;
    --size) SIZE="$2"; shift 2 ;;
    --model-id) MODEL_ID="$2"; shift 2 ;;
    --slug) SLUG="$2"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    *) echo "FAIL: unknown arg $1"; exit 1 ;;
  esac
done

if [ -z "$PROMPT" ]; then
  echo "FAIL: --prompt is required"
  exit 1
fi

case "$SIZE" in
  *x*) : ;;
  *) echo "FAIL: --size must look like 1080x1920 (got: $SIZE)"; exit 1 ;;
esac

if [ -z "$SLUG" ]; then
  SLUG="$(echo "$PROMPT" | tr '[:upper:]' '[:lower:]' | tr -c 'a-z0-9' ' ' | tr -s ' ' | cut -d' ' -f1-4 | tr ' ' '-')"
  [ -z "$SLUG" ] && SLUG="image"
fi

echo "OK: parsed args — model=$MODEL_ID size=$SIZE slug=$SLUG"

REQUEST_JSON="$(python3 - "$PROMPT" "$MODEL_ID" "$SIZE" <<'PYEOF'
import json, sys

prompt, model_id, size = sys.argv[1:4]
payload = {
    "model": model_id,
    "prompt": prompt,
    "size": size,
    "response_format": "url",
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

# ---- generate (synchronous) ----
RESP="$(curl -sS -X POST "$ENDPOINT" \
  -H "Authorization: Bearer $ARK_API_KEY" \
  -H "Content-Type: application/json" \
  -d "$REQUEST_JSON")"

IMAGE_URL="$(echo "$RESP" | python3 -c "import json,sys; d=json.load(sys.stdin); print((d.get('data') or [{}])[0].get('url',''))" 2>/dev/null)"
if [ -z "$IMAGE_URL" ]; then
  echo "FAIL: no image URL in response — response: $RESP"
  echo "      (If this is an endpoint/model-id error, see the TODO(verify) notes at the top of this script.)"
  exit 1
fi
echo "OK: image ready — $IMAGE_URL"

# ---- download ----
mkdir -p "$OUT_DIR"
OUT_FILE="$OUT_DIR/$(date +%y%m%d)-$SLUG.png"
if ! curl -sS -o "$OUT_FILE" "$IMAGE_URL"; then
  echo "FAIL: download failed"
  exit 1
fi
echo "OK: downloaded to $OUT_FILE"
echo "OK: done — $OUT_FILE"

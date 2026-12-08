#!/bin/sh
# 公開前の検査（引数なし）と、公開後の確認（--live）。どちらも失敗したら終了コード1。
set -e
cd "$(dirname "$0")/.."
URL="https://tettyan809-dotcom.github.io/ai-site-demo/"
fail(){ echo "NG: $1"; exit 1; }
# 停止スイッチ
grep -q '"stop": *true' STOP.json && fail "STOP.json で停止中"
# HTML の最低限の形
for f in $(git ls-files '*.html'); do
  grep -qi '<!doctype html>' "$f" || fail "$f に doctype がない"
  grep -qi '<meta name="viewport"' "$f" || fail "$f に viewport がない（スマホ表示）"
  grep -qi '<title>' "$f" || fail "$f に title がない"
done
# 秘密情報らしきものが入っていないか
if git ls-files | grep -v '^scripts/check.sh$' | xargs grep -nIE '(ghp_|github_pat_|sk-[A-Za-z0-9]{20}|BEGIN (RSA|OPENSSH) PRIVATE KEY)' 2>/dev/null; then fail "秘密情報らしき文字列"; fi
echo "OK: 公開前の検査"
if [ "$1" = "--live" ]; then
  MARK=$(sed -n 's/.*id="marker">\([^<]*\)<.*/\1/p' index.html)
  BODY=$(curl -fsSL "$URL") || fail "公開URLに接続できない"
  echo "$BODY" | grep -qF "$MARK" || fail "公開URLに確認ID $MARK がない（まだ反映されていない可能性）"
  echo "OK: 公開URL $URL で確認ID $MARK を確認"
fi

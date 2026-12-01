#!/usr/bin/env bash
# リリース本文を標準出力に書き出す。使い方: TAG=JP-Ver14.2Fix REPO=owner/name .github/scripts/release-notes.sh
# 構成: 手書きノート(docs/releases/<tag>.md) または自動生成の変更点 -> 翻訳の統計 -> インストール方法
set -euo pipefail

TAG="${TAG:?TAG を指定してください}"
REPO="${REPO:-${GITHUB_REPOSITORY:-Slaviaaa2/SCPSLTranslationJP}}"
INSTALLER_DIR="src/SCPSL日本語化インストーラー"

prev=$(git describe --tags --abbrev=0 --match 'JP-*' "${TAG}^" 2>/dev/null || true)
if [ -n "$prev" ]; then range="${prev}..${TAG}"; else range="$TAG"; fi

manual="docs/releases/${TAG}.md"
if git cat-file -e "${TAG}:${manual}" 2>/dev/null; then
  git show "${TAG}:${manual}"
  echo
else
  echo "## 主な変更点"
  echo
  tr_list=""; in_list=""; other_list=""
  while IFS= read -r hash; do
    [ -n "$hash" ] || continue
    subject=$(git log -1 --format=%s "$hash")
    short=$(git log -1 --format=%h "$hash")
    files=$(git show --name-only --format= "$hash")
    line="- ${subject} (${short})"$'\n'
    if grep -q '^JP/' <<<"$files"; then tr_list+="$line"
    elif grep -qF "${INSTALLER_DIR}/" <<<"$files"; then in_list+="$line"
    else other_list+="$line"; fi
  done < <(git rev-list --no-merges "$range")
  [ -n "$tr_list" ] && printf '### 翻訳\n%s\n' "$tr_list"
  [ -n "$in_list" ] && printf '### インストーラー\n%s\n' "$in_list"
  [ -n "$other_list" ] && printf '### ツール・その他\n%s\n' "$other_list"
  if [ -n "$prev" ]; then
    echo "**全差分**: https://github.com/${REPO}/compare/${prev}...${TAG}"
    echo
  fi
fi

if [ -n "$prev" ]; then
  stat=$(git diff --numstat "$prev" "$TAG" -- 'JP/*.txt' | awk '{ f++; n += $1 + $2 } END { print f + 0, n + 0 }')
  echo "翻訳の変更（${prev} から）: $(cut -d' ' -f1 <<<"$stat") ファイル、$(cut -d' ' -f2 <<<"$stat") 行"
  echo
fi

cat <<'NOTES_EOF' | sed -e "s|__TAG__|${TAG}|g" -e "s|__REPO__|${REPO}|g"
## インストール方法

### Windows 11（x64）：インストーラーを使う
1. ゲームを終了し、[Microsoft Store の日本語翻訳インストーラー](https://apps.microsoft.com/detail/9NCQH8LDRLK5?gl=JP&hl=ja-JP)を入手して起動します。
2. Steam のゲームフォルダーが自動検出されない場合は、手動で選択します。
3. 「更新履歴」を開き、ベータ版は「Beta・プレビュー版」または「すべて」を表示します。このリリースの `__TAG__` を選んで「このバージョンをインストール」を押します。

### Windows・Linux・Steam Deck：ZIP で手動インストール
1. [__TAG__.zip](https://github.com/__REPO__/releases/download/__TAG__/__TAG__.zip) を解凍し、`manifest.json` と翻訳ファイルが `__TAG__` フォルダーの直下に来るようにします。
2. Steam ライブラリでゲームの「管理」→「ローカルファイルを閲覧」を開き、`Translations` の下にそのフォルダーを置きます。
3. ゲームを起動し、設定で「日本語」を選びます。必要に応じてゲームを再起動してください。

インストーラー本体は翻訳 ZIP に同梱していません。
NOTES_EOF

#!/bin/bash
#
# setup.sh - github.com pushブロック設定スクリプト
#
# 使い方:
#   chmod +x setup.sh
#   ./setup.sh
#

set -e

HOOKS_DIR="$HOME/.config/git/hooks"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "========================================"
echo " github.com pushブロック設定"
echo "========================================"
echo ""

# Step 1: hooksディレクトリを作成
echo "[1/4] hooks ディレクトリを作成..."
mkdir -p "$HOOKS_DIR"
echo "      ✅ $HOOKS_DIR"

# Step 2: pre-push hookをコピー
echo "[2/4] pre-push hook をインストール..."
if [ -f "$SCRIPT_DIR/pre-push" ]; then
    cp "$SCRIPT_DIR/pre-push" "$HOOKS_DIR/pre-push"
else
    echo "      ❌ エラー: pre-push ファイルが見つかりません"
    echo "         pre-push スクリプトを同じディレクトリに配置してください"
    exit 1
fi
echo "      ✅ $HOOKS_DIR/pre-push"

# Step 3: 実行権限を付与
echo "[3/4] 実行権限を付与..."
chmod +x "$HOOKS_DIR/pre-push"
echo "      ✅ 完了"

# Step 4: Gitグローバル設定
echo "[4/4] Git グローバル設定を更新..."
git config --global core.hooksPath "$HOOKS_DIR"
echo "      ✅ core.hooksPath = $HOOKS_DIR"

echo ""
echo "========================================"
echo " ✅ セットアップ完了！"
echo "========================================"
echo ""
echo "設定確認:"
echo "  git config --global core.hooksPath"
echo ""
echo "設定解除:"
echo "  git config --global --unset core.hooksPath"
echo ""

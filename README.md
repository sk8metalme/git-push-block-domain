# github.com Push ブロック設定

会社PCから誤ってpublic github.comにpushすることを防止するためのGit hookです。

## 概要

| 項目 | 内容 |
|------|------|
| 対象 | github.com（SSH/HTTPS両方） |
| 除外 | `github.会社名.com`, `ghe.xxx` 形式（社内GHE） |
| 方式 | Git pre-push hook（グローバル設定） |

## ファイル構成

```
git-push-block/
├── README.md      # このファイル
├── pre-push       # Gitフックスクリプト
└── setup.sh       # 自動セットアップスクリプト
```

## セットアップ方法

### 方法1: 自動セットアップ（推奨）

```bash
# ダウンロードしたディレクトリに移動
cd git-push-block

# 実行権限を付与して実行
chmod +x setup.sh
./setup.sh
```

### 方法2: 手動セットアップ

```bash
# Step 1: hooksディレクトリを作成
mkdir -p ~/.config/git/hooks

# Step 2: pre-pushスクリプトをコピー
cp pre-push ~/.config/git/hooks/pre-push

# Step 3: 実行権限を付与
chmod +x ~/.config/git/hooks/pre-push

# Step 4: Gitグローバル設定に登録
git config --global core.hooksPath ~/.config/git/hooks
```

## 動作確認

```bash
# 設定が適用されているか確認
git config --global core.hooksPath

# 期待される出力:
# /Users/あなたのユーザー名/.config/git/hooks
```

## 動作イメージ

github.comへpushしようとすると以下のようにブロックされます:

```
==============================================
🚫 エラー: github.com へのpushはブロックされています
==============================================

リモート名: origin
リモートURL: git@github.com:username/repo.git

💡 対処方法:
   1. リモートURLが正しいか確認してください:
      git remote -v

   2. 社内GHEにpushする場合はURLを変更してください:
      git remote set-url origin <GHE_URL>

   3. 一時的にブロックを解除する場合 (非推奨):
      git push --no-verify

==============================================
```

## 設定解除方法

```bash
# グローバルhooksPath設定を解除
git config --global --unset core.hooksPath

# フックスクリプトを削除（任意）
rm ~/.config/git/hooks/pre-push
```

## 注意事項

- この設定は**グローバル**に適用されます（全リポジトリ対象）
- リポジトリ固有のhooksがある場合、そちらは無効化されます
- `git push --no-verify`でブロックを回避できます（緊急時のみ使用）

## 社内GHEのURL形式

以下の形式は**ブロック対象外**です:

- `github.会社名.com`
- `github.会社名.co.jp`
- `ghe.会社名.com`
- `ghe.会社名.co.jp`

その他のドメイン形式を使用している場合は、`pre-push`スクリプトの正規表現を調整してください。

## トラブルシューティング

### Q: 社内GHEもブロックされてしまう

`pre-push`スクリプトの正規表現を確認してください。社内GHEのドメインが除外パターンに含まれていない可能性があります。

```bash
# 現在のpre-pushスクリプトを確認
cat ~/.config/git/hooks/pre-push
```

### Q: 特定のリポジトリだけグローバルhookを無効化したい

リポジトリ内で`core.hooksPath`を空に設定します:

```bash
cd /path/to/repo
git config core.hooksPath ""
```

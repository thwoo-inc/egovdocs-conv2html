# e-Gov XML/DTA to HTML Converter

e-Gov（電子政府）からダウンロードしたXMLファイルとDTAファイルを、見やすいHTML形式に一括変換するツールです。

## 概要

このツールは以下の機能を提供します：

- **XMLファイルのHTML変換**: XMLファイル内のXSL参照を自動検出し、xsltprocを使用してHTMLに変換
- **DTAファイルのHTML変換**: 社会保険関連のDTAファイルを見やすいテーブル形式のHTMLに変換
- **一括処理**: 指定したディレクトリ配下のすべてのXML/DTAファイルを再帰的に検索して変換

## 必要な環境

### 必須

- **macOS** または **Linux**
- **Bash** (シェルスクリプト実行用)
- **Python 3** (DTA変換用)
- **xsltproc** (XML変換用)

### xsltprocのインストール

macOSの場合、通常はプリインストールされていますが、ない場合は以下でインストール：

```bash
brew install libxslt
```

Linuxの場合：

```bash
# Ubuntu/Debian
sudo apt-get install xsltproc

# CentOS/RHEL
sudo yum install libxslt
```

## ファイル構成

```
egovdocs-xml2html/
├── README.md              # このファイル
├── convert-html.sh        # メインスクリプト（XML & DTA → HTML変換）
├── dta2html.py           # DTA変換用Pythonスクリプト
└── samples/              # サンプルデータディレクトリ
    ├── 1381251208671663/
    │   ├── 202512010302177294.xml
    │   ├── kagami.xsl
    │   └── SHFD0039.DTA
    ├── 1381251108349434/
    │   └── ...
    └── 1381251108349433/
        └── ...
```

## 使い方

### 基本的な使い方

```bash
./convert-html.sh <対象ディレクトリ>
```

### 実行例

```bash
# samplesディレクトリ内のファイルを変換
./convert-html.sh samples

# 別のディレクトリを指定
./convert-html.sh /path/to/egov-data

# カレントディレクトリを変換
./convert-html.sh .
```

### 出力

- 変換されたHTMLファイルは、元のファイルと同じディレクトリに `.html` 拡張子で保存されます
- 例: `202512010302177294.xml` → `202512010302177294.html`
- 例: `SHFD0039.DTA` → `SHFD0039.html`

## 変換の仕組み

### XMLファイルの変換

1. 指定ディレクトリ配下の全 `.xml` ファイルを検索
2. 各XMLファイル内の `<?xml-stylesheet href="...">` からXSLファイル名を抽出
3. 同じディレクトリ内のXSLファイルを使用して `xsltproc` でHTML変換

### DTAファイルの変換

1. 指定ディレクトリ配下の全 `.DTA` / `.dta` ファイルを検索
2. CP932エンコーディングでファイルを読み込み
3. カンマ区切りデータを解析してHTMLテーブルを生成
4. 見やすいスタイル付きHTMLとして出力

## DTAファイルのデータ形式

DTAファイルは以下のようなフォーマットで解析されます：

| 列 | 項目名 | 説明 |
|---|---|---|
| 1 | コード1 | 識別コード |
| 2 | コード2 | サブコード |
| 3 | コード3 | 追加コード |
| 4 | 郵便番号1 | 郵便番号（上3桁） |
| 5 | 郵便番号2 | 郵便番号（下4桁） |
| 6 | 住所 | 事業所住所 |
| 7 | 会社名 | 事業所名 |
| 8 | 氏名 | 担当者名 |
| 9 | 電話番号 | 連絡先電話番号 |
| 10 | その他 | 備考・その他情報 |

## トラブルシューティング

### xsltprocコマンドが見つからない

```bash
# macOS
brew install libxslt

# Linux (Ubuntu/Debian)
sudo apt-get install xsltproc
```

### Python3が見つからない

```bash
# macOS
brew install python3

# Linux (Ubuntu/Debian)
sudo apt-get install python3
```

### 文字化けが発生する

DTAファイルは通常CP932 (Shift_JIS) エンコーディングです。`dta2html.py` は自動的にCP932として読み込みますが、それでも文字化けする場合は、ファイルのエンコーディングを確認してください。

```bash
file <ファイル名>
nkf -g <ファイル名>
```

### 権限エラーが発生する

スクリプトに実行権限を付与してください：

```bash
chmod +x convert-html.sh
```

## サンプルデータ

`samples/` ディレクトリには、実際のe-Govデータのサンプルが含まれています：

- 社会保険料額情報
- 増減内訳書
- 被保険者データ

これらのサンプルデータを使って動作確認ができます。

## ライセンス

このプロジェクトは内部利用を目的としています。

## 開発者向け情報

### スクリプトの構造

- **convert-html.sh**: メインスクリプト。XMLとDTAの変換を統合管理
- **dta2html.py**: DTA専用変換スクリプト。convert-html.shから呼び出される

### カスタマイズ

DTAファイルのフォーマットが異なる場合は、`dta2html.py` 内のテーブルヘッダーやデータマッピングを調整してください。

```python
# dta2html.py の 112-119行目あたり
<th>コード1</th>
<th>コード2</th>
<th>コード3</th>
...
```

## サポート

問題が発生した場合は、以下の情報を含めて報告してください：

- OS/環境
- エラーメッセージ
- 実行したコマンド
- サンプルデータ（機密情報を除く）

#!/bin/bash

# 引数チェック
if [ $# -eq 0 ]; then
  echo "使用方法: $0 <対象ディレクトリ>"
  echo ""
  echo "例: $0 samples"
  echo "    $0 /path/to/egov-data"
  exit 1
fi

target_dir="$1"

# ディレクトリの存在確認
if [ ! -d "$target_dir" ]; then
  echo "エラー: ディレクトリが見つかりません: $target_dir"
  exit 1
fi

echo "========================================="
echo "  XML & DTA → HTML 一括変換ツール"
echo "========================================="
echo ""
echo "対象ディレクトリ: $target_dir"
echo ""

# XMLファイルの変換
echo "■ XMLファイルの変換を開始..."
xml_count=0
find "$target_dir" -name "*.xml" -type f | while read xml_file; do
  # XMLファイルのディレクトリを取得
  xml_dir=$(dirname "$xml_file")

  # XMLファイルからXSLファイル名を抽出
  xsl_file=$(grep -o 'href="[^"]*\.xsl"' "$xml_file" | head -1 | sed 's/href="//;s/"//')

  if [ -n "$xsl_file" ]; then
    # XSLファイルのフルパスを構築
    xsl_path="$xml_dir/$xsl_file"

    # 出力ファイル名（拡張子を.htmlに変更）
    html_file="${xml_file%.xml}.html"

    # XSLファイルが存在する場合のみ変換
    if [ -f "$xsl_path" ]; then
      echo "  [XML] $xml_file → $html_file"
      xsltproc -o "$html_file" "$xsl_path" "$xml_file"
      xml_count=$((xml_count + 1))
    else
      echo "  [警告] XSLファイルが見つかりません: $xsl_path"
    fi
  else
    echo "  [スキップ] XSL参照が見つかりません: $xml_file"
  fi
done

echo ""
echo "■ DTAファイルの変換を開始..."
dta_count=0
find "$target_dir" \( -name "*.DTA" -o -name "*.dta" \) -type f | while read dta_file; do
  echo "  [DTA] $dta_file → ${dta_file%.*}.html"
  python3 dta2html.py "$dta_file"
  dta_count=$((dta_count + 1))
done

echo ""
echo "========================================="
echo "  変換完了！"
echo "========================================="
echo ""
echo "生成されたHTMLファイル："
find "$target_dir" -name "*.html" -type f | sort


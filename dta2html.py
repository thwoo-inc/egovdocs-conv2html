#!/usr/bin/env python3
import sys
import csv
from pathlib import Path

def dta_to_html(dta_file):
    """DTAファイルをHTMLテーブルに変換"""

    output_file = Path(dta_file).with_suffix('.html')

    # ファイルをCP932で読み込み
    try:
        with open(dta_file, 'r', encoding='cp932', errors='ignore') as f:
            lines = f.readlines()
    except Exception as e:
        print(f"エラー: {e}")
        return

    # ヘッダー情報（1行目）
    header_line = lines[0].strip() if lines else ""

    # データ行（2行目以降、カンマ区切り）
    data_lines = []
    for line in lines[1:]:
        # バイナリデータや不正な行をスキップ
        if ',' in line:
            fields = line.strip().split(',')
            if len(fields) >= 5:  # 最低限のフィールド数があれば追加
                data_lines.append(fields)

    # HTML生成
    html = f"""<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>DTAデータ表示 - {Path(dta_file).name}</title>
  <style>
    body {{
      font-family: 'Yu Gothic', 'Meiryo', sans-serif;
      padding: 20px;
      background-color: #f5f5f5;
      max-width: 1400px;
      margin: 0 auto;
    }}
    h1 {{
      color: #333;
      border-bottom: 3px solid #4CAF50;
      padding-bottom: 10px;
    }}
    .info {{
      background-color: #e3f2fd;
      padding: 15px;
      border-radius: 5px;
      margin: 20px 0;
    }}
    table {{
      width: 100%;
      border-collapse: collapse;
      background-color: white;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      margin-top: 20px;
    }}
    th {{
      background-color: #4CAF50;
      color: white;
      padding: 12px 8px;
      text-align: left;
      font-weight: bold;
      font-size: 14px;
      position: sticky;
      top: 0;
    }}
    td {{
      padding: 10px 8px;
      border-bottom: 1px solid #ddd;
      font-size: 14px;
    }}
    tr:hover {{
      background-color: #f5f5f5;
    }}
    .data-row:nth-child(even) {{
      background-color: #fafafa;
    }}
    pre {{
      background-color: #f4f4f4;
      padding: 10px;
      border-radius: 4px;
      overflow-x: auto;
      font-family: 'Courier New', monospace;
    }}
  </style>
</head>
<body>
  <h1>DTAデータ表示</h1>

  <div class="info">
    <p><strong>ファイル名:</strong> <code>{Path(dta_file).name}</code></p>
    <p><strong>データ行数:</strong> {len(data_lines)}行</p>
  </div>

  <h2>ヘッダー情報</h2>
  <pre>{header_line}</pre>

  <h2>データ</h2>
  <table>
    <thead>
      <tr>
        <th>No.</th>
        <th>コード1</th>
        <th>コード2</th>
        <th>コード3</th>
        <th>郵便番号1</th>
        <th>郵便番号2</th>
        <th>住所</th>
        <th>会社名</th>
        <th>氏名</th>
        <th>電話番号</th>
        <th>その他</th>
      </tr>
    </thead>
    <tbody>
"""

    # データ行を追加
    for idx, fields in enumerate(data_lines, 1):
        html += f'      <tr class="data-row">\n'
        html += f'        <td>{idx}</td>\n'
        for i in range(min(10, len(fields))):
            value = fields[i].strip()
            html += f'        <td>{value}</td>\n'
        # 10列に満たない場合は空セルを追加
        for i in range(len(fields), 10):
            html += f'        <td></td>\n'
        html += f'      </tr>\n'

    html += """    </tbody>
  </table>
</body>
</html>
"""

    # HTMLファイルを保存
    with open(output_file, 'w', encoding='utf-8') as f:
        f.write(html)

    print(f"変換完了: {output_file}")

if __name__ == '__main__':
    if len(sys.argv) < 2:
        print("使用方法: python3 dta2html.py <DTAファイル>")
        sys.exit(1)

    dta_to_html(sys.argv[1])

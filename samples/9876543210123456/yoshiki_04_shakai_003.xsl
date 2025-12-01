<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:decimal-format NaN="" />

  <!-- <xsl:template match="ShakaiHokenRyouGakuJouhou"> -->
  <xsl:template match="ShakaiHokenRyouGakuJouhouList">
    <html>
      <!-- HTMLヘッダ出力 -->
      <xsl:call-template name="htmlHeader"/>
      <body style="word-break:break-all;">
        <xsl:variable name="listCount" select="count(shakaiHokenRyougakuList)"/>
        <!-- 表面出力 -->
        <xsl:call-template name="frontPage">
          <xsl:with-param name="listCount" select="$listCount"/>
        </xsl:call-template>
      </body>
    </html>
  </xsl:template>

  <xsl:template name="frontPage">
    <xsl:param name="listNum" select="1"/>
    <xsl:param name="listCount"/>
    <xsl:if test="$listNum &lt;= $listCount">
        <table class="outline" cellpadding="20px" cellspacing="0">
          <tr>
            <td class="outline">
              <!-- お知らせ出力 -->
              <xsl:call-template name="oshirase">
                <xsl:with-param name="listNum" select="$listNum"/>
              </xsl:call-template>
              <!-- タイトル出力 -->
              <xsl:call-template name="title"/>
              <!-- 内訳出力 -->
              <xsl:call-template name="contents">
                <xsl:with-param name="listNum" select="$listNum"/>
              </xsl:call-template>
              <!-- 説明文出力 -->
              <xsl:call-template name="caption">
                <xsl:with-param name="listNum" select="$listNum"/>
              </xsl:call-template>
              <!-- 年金事務所出力 -->
              <xsl:call-template name="jimusho">
                <xsl:with-param name="listNum" select="$listNum"/>
              </xsl:call-template>
            </td>
          </tr>
        </table>

      <xsl:call-template name="frontPage">
        <xsl:with-param name="listNum" select="$listNum + 1"/>
        <xsl:with-param name="listCount" select="$listCount"/>
      </xsl:call-template>
    </xsl:if>
  </xsl:template>

  <xsl:template name="oshirase">
    <xsl:param name="listNum"/>
              <table class="Rterritory" cellpadding="3" cellspacing="0">
                <colgroup>
                  <col width="786px" />
                  <col width="514px" />
                </colgroup>
                <tr>
                  <td></td>
                  <td class="oshirase allline solid">
                    <xsl:call-template name="loop">
                      <xsl:with-param name="str" select="shakaiHokenRyougakuList[$listNum]/header/oshirase"/>
                    </xsl:call-template>
                  </td>
                </tr>
              </table>
  </xsl:template>

  <xsl:template name="title">
                <table class="title">
                <colgroup>
                  <col width="400px" />
                  <col width="500px" />
                  <col width="400px" />
                </colgroup>
                <tr>
                  <td></td>
                  <td class="title">社　 会　 保　 険　 料　 額　 情　 報</td>
                  <td></td>
                </tr>
              </table>
  </xsl:template>

  <xsl:template name="contents">
    <xsl:param name="listNum"/>
    <xsl:variable name="shakaiHokenRyougaku" select="shakaiHokenRyougakuList[$listNum]"/>
    <xsl:variable name="header" select="$shakaiHokenRyougaku/header"/>
              <table class="detail" cellspacing="0" cellpadding="0">
                <colgroup>
                  <col width="140px"/>
                  <col width="80px"/>
                  <col width="30px"/>
                  <col width="80px"/>
                  <col width="110px"/>
                  <col width="110px"/>
                  <col width="110px"/>
                  <col width="540px"/>
                  <col width="80px"/>
                </colgroup>
                <tr>
                  <td class="midashiC allline">事業所整理記号</td>
                  <td class="midashiC linetrb" colspan="2">事業所番号</td>
                  <td class="midashiC linetrb" colspan="2">納 付 目 的 年 月</td>
                  <td class="midashiC linetrb" colspan="2">納　 付　 期　 限</td>
                  <td colspan="2"></td>
                </tr>
                <tr>
                  <td class="bigC linelrb"><xsl:value-of select="$header/jigyoshoSeiriKigo" /></td>
                  <td class="bigC linerb" colspan="2"><xsl:value-of select="$header/jigyoshoNum" /></td>
                  <td class="bigC linerb" colspan="2"><xsl:value-of select="$shakaiHokenRyougaku/nouhuMokutekiYmGengou" /><xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/nouhuMokutekiYmYear, '##') = ''"><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="$shakaiHokenRyougaku/nouhuMokutekiYmYear" /></xsl:when><xsl:when test="format-number($shakaiHokenRyougaku/nouhuMokutekiYmYear, '##') = '1'"> 元</xsl:when><xsl:otherwise><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="format-number($shakaiHokenRyougaku/nouhuMokutekiYmYear, '##')" /></xsl:otherwise></xsl:choose> 年 <xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/nouhuMokutekiYmMonth, '##') = ''"><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="$shakaiHokenRyougaku/nouhuMokutekiYmMonth" /></xsl:when><xsl:otherwise> <xsl:value-of select="format-number($shakaiHokenRyougaku/nouhuMokutekiYmMonth, '##')" /></xsl:otherwise></xsl:choose> 月</td>
                  <td class="bigC linerb" colspan="2"><xsl:value-of select="$shakaiHokenRyougaku/nouhuKigenGengou" /><xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/nouhuKigenYear, '##') = ''"><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="$shakaiHokenRyougaku/nouhuKigenYear" /></xsl:when><xsl:when test="format-number($shakaiHokenRyougaku/nouhuKigenYear, '##') = '1'"> 元</xsl:when><xsl:otherwise><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="format-number($shakaiHokenRyougaku/nouhuKigenYear, '##')" /></xsl:otherwise></xsl:choose> 年 <xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/nouhuKigenMonth, '##') = ''"><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="$shakaiHokenRyougaku/nouhuKigenMonth" /></xsl:when><xsl:otherwise> <xsl:value-of select="format-number($shakaiHokenRyougaku/nouhuKigenMonth, '##')" /></xsl:otherwise></xsl:choose> 月 <xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/nouhuKigenDate, '##') = ''"><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="$shakaiHokenRyougaku/nouhuKigenDate" /></xsl:when><xsl:otherwise> <xsl:value-of select="format-number($shakaiHokenRyougaku/nouhuKigenDate, '##')" /></xsl:otherwise></xsl:choose> 日</td>
                  <td colspan="2"></td>
                </tr>
                <tr>
                  <td class="linetb" colspan="7" height="30px"></td>
                  <td colspan="2" height="30px"></td>
                </tr>
                <tr>
                  <td class="midashiC allline" colspan="2">健　康　保　険　料</td>
                  <td class="midashiC linetrb" colspan="3">厚 生 年 金 保 険 料</td>
                  <td class="midashiC linetrb" colspan="2">子ども・子育て拠出金</td>
                  <td colspan="2"></td>
                </tr>
                <tr>
                  <td class="bigR linelrb" colspan="2"><xsl:value-of select="$shakaiHokenRyougaku/kenkouHokenRyou" /> 円</td>
                  <td class="bigR linerb" colspan="3"><xsl:value-of select="$shakaiHokenRyougaku/kouseiNenkinHokenRyou" /> 円</td>
                  <td class="bigR linerb" colspan="2"><xsl:value-of select="$shakaiHokenRyougaku/kodomoKosodateKyoshutsuKin" /> 円</td>
                  <td colspan="2"></td>
                </tr>
                <tr>
                  <td class="linetb" colspan="2" height="30px"></td>
                  <td class="linet" colspan="5" height="30px"></td>
                  <td colspan="2" height="30px"></td>
                </tr>
                <tr>
                  <td class="midashiC allline" colspan="2">合　　計　　額</td>
                  <td colspan="7"></td>
                </tr>
                <tr>
                  <td class="bigR linelrb" colspan="2"><xsl:value-of select="$shakaiHokenRyougaku/total" /> 円</td>
                  <td colspan="7"></td>
                </tr>
              </table>
              <table class="jigyosho">
                <colgroup>
                  <col width="660px"/>
                  <col width="105px"/>
                  <col width="395px"/>
                  <col width="40px"/>
                  <col width="80px"/>
                </colgroup>
                <tr>
                  <td></td>
                  <td class="bigTL2 linelt jgshAddr"><xsl:value-of select="$shakaiHokenRyougaku/jigyoushoPostCode" /></td>
                  <td colspan="2" class="bigL linetr jgshAddr">
                    <xsl:call-template name="loop">
                      <xsl:with-param name="str" select="$shakaiHokenRyougaku/jigyoushoShozaichi" />
                    </xsl:call-template>
                  </td>
                  <td></td>
                </tr>
                <tr>
                  <td></td>
                  <td class="bigL linelb"></td>
                  <td class="bigL lineb jgshName">
                    <xsl:call-template name="loop">
                      <xsl:with-param name="str" select="$header/jigyoshoName" />
                    </xsl:call-template>
                  </td>
                  <td class="bigL linerb jgshName"><br />様</td>
                  <td></td>
                </tr>
              </table>
  </xsl:template>

  <xsl:template name="caption">
    <xsl:param name="listNum"/>
    <xsl:variable name="shakaiHokenRyougaku" select="shakaiHokenRyougakuList[$listNum]"/>
              <table class="caption" >
                <colgroup>
                  <col width="1300px" />
                </colgroup>
                <tr>
                  <td class="normalTL allline_zero">
                      上記は、<xsl:value-of select="$shakaiHokenRyougaku/nouhuMokutekiYmGengou" /><xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/nouhuMokutekiYmYear, '##') = ''"><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="$shakaiHokenRyougaku/nouhuMokutekiYmYear" /></xsl:when><xsl:when test="format-number($shakaiHokenRyougaku/nouhuMokutekiYmYear, '##') = '1'">元</xsl:when><xsl:otherwise><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="format-number($shakaiHokenRyougaku/nouhuMokutekiYmYear, '##')" /></xsl:otherwise></xsl:choose>年<xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/nouhuMokutekiYmMonth, '##') = ''"><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text><xsl:value-of select="$shakaiHokenRyougaku/nouhuMokutekiYmMonth" /></xsl:when><xsl:otherwise> <xsl:value-of select="format-number($shakaiHokenRyougaku/nouhuMokutekiYmMonth, '##')" /></xsl:otherwise></xsl:choose>月分の保険料見込み額のお知らせです。<br/>
                    別途「納入告知書」または「保険料納入告知額・領収済額通知書」を送付しますので、必ずご確認ください。
                  </td>
                </tr>
              </table>
  </xsl:template>

  <xsl:template name="jimusho">
    <xsl:param name="listNum"/>
    <xsl:variable name="shakaiHokenRyougaku" select="shakaiHokenRyougakuList[$listNum]"/>
    <xsl:variable name="header" select="$shakaiHokenRyougaku/header"/>
              <table class="jimusho" cellpadding="1" cellspacing="0">
                <colgroup>
                  <col width="1020px" />
                  <col width="40px" />
                  <col width="40px" />
                  <col width="40px" />
                  <col width="40px" />
                  <col width="40px" />
                  <col width="40px" />
                  <col width="40px" />
                </colgroup>
                <tr>
                  <td></td>
                  <td class="normalL"><xsl:value-of select="$shakaiHokenRyougaku/hakkouYmdGengou" /></td>
                  <td class="normalR"><xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/hakkouYmdYear, '##') = ''"><xsl:value-of select="$shakaiHokenRyougaku/hakkouYmdYear" /></xsl:when><xsl:when test="format-number($shakaiHokenRyougaku/hakkouYmdYear, '##') = '1'">元</xsl:when><xsl:otherwise><xsl:value-of select="format-number($shakaiHokenRyougaku/hakkouYmdYear, '##')" /></xsl:otherwise></xsl:choose></td>
                  <td class="normalL"><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text>年</td>
                  <td class="normalR"><xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/hakkouYmdMonth, '##') = ''"><xsl:value-of select="$shakaiHokenRyougaku/hakkouYmdMonth" /></xsl:when><xsl:otherwise><xsl:value-of select="format-number($shakaiHokenRyougaku/hakkouYmdMonth, '##')" /></xsl:otherwise></xsl:choose></td>
                  <td class="normalL"><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text>月</td>
                  <td class="normalR"><xsl:choose><xsl:when test="format-number($shakaiHokenRyougaku/hakkouYmdDate, '##') = ''"><xsl:value-of select="$shakaiHokenRyougaku/hakkouYmdDate" /></xsl:when><xsl:otherwise><xsl:value-of select="format-number($shakaiHokenRyougaku/hakkouYmdDate, '##')" /></xsl:otherwise></xsl:choose></td>
                  <td class="normalL"><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text>日</td>
                </tr>
                <tr>
                  <td></td>
                  <td class="normalL" colspan="7">日本年金機構</td>
                </tr>
                <tr>
                  <td></td>
                  <td class="normalL" colspan="3"><xsl:value-of select="$header/nenkinJimusho1" /></td>
                  <td class="normalR" colspan="4"> 年金事務所</td>
                </tr>
              </table>
  </xsl:template>

  <xsl:template name="htmlHeader">
      <head>
        <META http-equiv="X-UA-Compatible" content="IE=11" />
        <title>社会保険料額情報</title>
        <style type="text/css">
          <!-- reset.css Start -->
          /* http://meyerweb.com/eric/tools/css/reset/
             v2.0 | 20110126
             License: none (public domain)
          */

          html, body, div, span, applet, object, iframe,
          h1, h2, h3, h4, h5, h6, p, blockquote, pre,
          a, abbr, acronym, address, big, cite, code,
          del, dfn, em, img, ins, kbd, q, s, samp,
          small, strike, strong, sub, sup, tt, var,
          b, u, i, center,
          dl, dt, dd, ol, ul, li,
          fieldset, form, label, legend,
          table, caption, tbody, tfoot, thead, tr, th, td,
          article, aside, canvas, details, embed,
          figure, figcaption, footer, header, hgroup,
          menu, nav, output, ruby, section, summary,
          time, mark, audio, video {
              margin: 0;
              padding: 0;
              border: 0;
              font-size: 100%;
              font: inherit;
              /* vertical-align: baseline; */
          }
          /* HTML5 display-role reset for older browsers */
          article, aside, details, figcaption, figure,
          footer, header, hgroup, menu, nav, section {
              display: block;
          }
          body {
              line-height: 1;
          }
          ol, ul {
              list-style: none;
          }
          blockquote, q {
              quotes: none;
          }
          blockquote:before, blockquote:after,
          q:before, q:after {
              content: '';
              content: none;
          }
          table {
              border-collapse: collapse;
              border-spacing: 0;
          }
          <!-- reset.css End -->
          body {
            font-family : "Yu Mincho", serif;
          }
          <!--テーブル属性-->
          td {
              padding-top: 2px;
          }
          table.outline {             <!--外枠-->
            border :1px solid #000000;
            width: 1400px;
            height: 1060px;
            margin: 20px;
          }
          table.title {
              border-collapse: collapse;
              width: 1300px;
              table-layout: fixed;
              margin: 100px 80px 35px 80px;
          }
          table.detail {             <!--通知書領域テーブル-->
              border-collapse: collapse;
              width: 1300px;
              table-layout: fixed;
              margin: 35px 80px 30px 80px;
          }
          table.jigyosho {             <!--通知書領域テーブル-->
              border-collapse: collapse;
              width: 1300px;
              table-layout: fixed;
              margin: 30px 80px 25px 80px;
          }
          table.caption {             <!--通知書領域テーブル-->
              border-collapse: collapse;
              width: 1300px;
              table-layout: fixed;
              margin: 25px 80px 30px 80px;
          }
          table.jimusho {             <!--通知書領域テーブル-->
              border-collapse: collapse;
              width: 1300px;
              table-layout: fixed;
              margin: 30px 80px 30px 80px;
          }
          td.outline {             <!--セル定義(外枠)-->
              vertical-align :top;
              text-align :center;
          }
          td.allline {             <!--セル定義(ライン有)-->
              border-top :1px solid #000000;
              border-left :1px solid #000000;
              border-right :1px solid #000000;
              border-bottom :1px solid #000000;
          }
          td.linetb {             <!--セル定義(ライン有)-->
              border-top :1px solid #000000;
              border-bottom :1px solid #000000;
          }
          td.linetrb {             <!--セル定義(ライン有)-->
              border-top :1px solid #000000;
              border-right :1px solid #000000;
              border-bottom :1px solid #000000;
          }
          td.linelrb {             <!--セル定義(ライン有)-->
              border-left :1px solid #000000;
              border-right :1px solid #000000;
              border-bottom :1px solid #000000;
          }
          td.linerb {             <!--セル定義(ライン有)-->
              border-right :1px solid #000000;
              border-bottom :1px solid #000000;
          }
          td.linetr {             <!--セル定義(ライン有)-->
              border-top :1px solid #000000;
              border-right :1px solid #000000;
          }
          td.linelt {             <!--セル定義(ライン有)-->
              border-top :1px solid #000000;
              border-left :1px solid #000000;
          }
          td.linet {             <!--セル定義(ライン有)-->
              border-top :1px solid #000000;
          }
          td.linelb {             <!--セル定義(ライン有)-->
              border-left :1px solid #000000;
              border-bottom :1px solid #000000;
          }
          td.lineb {             <!--セル定義(ライン有)-->
              border-bottom :1px solid #000000;
          }
          td.jgshAddr {
              height :80.5px;
              padding :10px;
              line-height :28px;
              vertical-align :top;
          }
          td.jgshName {
              height :61px;
              padding :10px;
              line-height :20px;
              vertical-align :top;
          }

          table.Lterritory {
              width :320px;
              table-layout :fixed;
          }
          table.Rterritory {
              width :1300px;
              table-layout :fixed;
              margin: 40px 80px 0px 80px;
          }
          
          td.title {               <!--標題-->
              font-size: 26px;
              font-weight: bold;
              text-align: center;
              color: #000000;
          }
          .midashi {             <!--見出し項目-->
              font-size :7pt;
              text-align :left;
              color :#000000;
          }
          .midashiC {             <!--見出し項目-->
              height: 40px;
              font-size :12pt;
              text-align :center;
              color :#000000;
          }
          .smallL {             <!--埋込データ-->
              font-size :7pt;
              text-align :left;
              color :#000000;
          }
          .smallLG {             <!--固定文字-->
              font-size :7pt;
              text-align :left;
              color :#000000;
          }
          .smallTL {             <!--埋込データ-->
              font-size :7pt;
              vertical-align :top;
              text-align :left;
              color :#000000;
          }
          .oshirase {             <!--埋込データ-->
              height: 115px;
              line-height: 11px;
              font-size: 7.5pt;
              vertical-align: top;
              text-align: left;
              color: #000000;
              word-wrap: break-word;
              overflow-wrap: break-word;
          }
          .smallC {             <!--埋込データ-->
              font-size :7pt;
              text-align :center;
              color :#000000;
          }
          .smallR {             <!--埋込データ-->
              font-size :7pt;
              text-align :right;
              color :#000000;
          }
          .smallRG {             <!--固定文字-->
              font-size :7pt;
              text-align :right;
              color :#000000;
          }
          .normalR {               <!--埋込データ-->
              font-size: 18px;
              line-height: 34px;
              text-align: right;
              color: #000000;
          }
          .normalL {               <!--埋込データ-->
              font-size: 18px;
              line-height: 34px;
              text-align :left;
              color :#000000;
          }
          .normalTL {               <!--埋込データ-->
              font-size: 18px;
              line-height: 24px;
              vertical-align: top;
              text-align: left;
              color: #000000;
          }
          .normalC {               <!--埋込データ-->
              font-size :8pt;
              text-align :center;
              color :#000000;
          }
          .bigC {               <!--埋込データ-->
              height: 40px;
              font-size: 20px;
              text-align: center;
              color: #000000;
          }
          .bigL {               <!--埋込データ-->
              height: 25px;
              font-size: 20px;
              /* text-align: left; */
              color: #000000;
          }
          .bigR {               <!--埋込データ-->
              height: 40px;
              padding-right: 18px;
              font-size: 20px;
              text-align: right;
              color: #000000;
          }
          .bigTL {               <!--埋込データ-->
              font-size: 20px;
              line-height: 26px;
              vertical-align: top;
              text-align: left;
              color: #000000;
          }
          .bigTL2 {               <!--埋込データ-->
              height: 25px;
              font-size: 20px;
              line-height: 26px;
              vertical-align: top;
              /* text-align: left; */
              color: #000000;
          }
          br.kaipage {             <!--改行フォント-->
              font-size :10px;
          }
          pre.oshirase {
              word-wrap :break-word;
              font-size :7pt;
          }
          pre.big {
              word-wrap :break-word;
              font-size :9pt;
          }
        </style>
      </head>
  </xsl:template>

  <!--br対応-->
  <xsl:template name="loop">
    <xsl:param name="str"/>
    <xsl:choose>
      <xsl:when test="contains($str,'&lt;br/>')">
        <xsl:variable name="sub" select="substring-before($str,'&lt;br/>')"/>
        <xsl:value-of select="$sub" disable-output-escaping="yes" />
          <br/>
          
          <xsl:call-template name="loop">
            <xsl:with-param name="str" select="substring-after($str,'&lt;br/>')"/>
          </xsl:call-template>
      </xsl:when>
      
      <xsl:otherwise>
        <xsl:value-of select="$str" disable-output-escaping="yes" />
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

</xsl:stylesheet>

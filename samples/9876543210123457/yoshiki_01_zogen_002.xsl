<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="ZougenUchiwakeSho">
    <html>
      <!-- HTMLヘッダ出力 -->
      <xsl:call-template name="htmlHeader"/>
      <body style="word-break:break-all;">
        <xsl:variable name="itemLineNum" select="29"/>
        <xsl:variable name="itemCount" select="count(kojinbetsuUchiwake)"/>
        <xsl:variable name="maxPage" select="ceiling($itemCount div $itemLineNum)"/>

        <!-- 表面出力 -->
        <xsl:call-template name="frontPage">
          <xsl:with-param name="pageNum" select="1"/>
          <xsl:with-param name="maxPage" select="$maxPage"/>
          <xsl:with-param name="itemLineNum" select="$itemLineNum"/>
        </xsl:call-template>

        <!-- 裏面出力 -->
        <xsl:call-template name="backPage"/>
      </body>
    </html>
  </xsl:template>

  <xsl:template name="frontPage">
    <xsl:param name="pageNum" select="1"/>
    <xsl:param name="maxPage"/>
    <xsl:param name="itemLineNum"/>
    <xsl:variable name="startItem" select="(($pageNum - 1) * $itemLineNum) + 1"/>
    <xsl:variable name="endItem" select="$itemLineNum * $pageNum"/>
    <xsl:if test="$pageNum &lt;= $maxPage">
        <section class="pages">
        <div>
          <table class="Rterritory" cellpadding="3" cellspacing="0">
            <colgroup>
              <col width="975px"/>
              <col width="434px"/>
              <col width="40px"/>
              <col width="24px"/>
              <col width="16px"/>
            </colgroup>
            <!-- ページ番号出力 -->
            <xsl:variable name="outPageNum">
              <xsl:choose>
                <xsl:when test="kojinbetsuUchiwake[$startItem]/pageNum and kojinbetsuUchiwake[$startItem]/pageNum != ''"><xsl:value-of select="kojinbetsuUchiwake[$startItem]/pageNum"/></xsl:when>
                <xsl:when test="pageNum and pageNum != ''"><xsl:value-of select="pageNum"/></xsl:when>
                <xsl:otherwise><xsl:value-of select="$pageNum"/></xsl:otherwise>
              </xsl:choose>
            </xsl:variable>
            <xsl:call-template name="page">
                <xsl:with-param name="pageNum" select="$outPageNum"/>
            </xsl:call-template>
            <!-- お知らせ出力 -->
            <xsl:call-template name="oshirase"/>
          </table>
          <table class="base" cellspacing="0" cellpadding="0">
            <tbody>
              <col width="14" span="2"/>
              <col width="16" span="6"/>
              <col width="14" span="2"/>
              <col width="14" span="11"/>
              <col width="13" span="3"/>
              <col width="14" span="11"/>
              <col width="13" span="3"/>
              <col width="14" span="11"/>
              <col width="13" span="3"/>
              <col width="14" span="10"/>
              <col width="14" span="11"/>
              <col width="14" span="9"/>
              <col width="14" span="2"/>
              <col width="14" span="11"/>
              <col width="14" span="11"/>
              <!-- タイトル出力 -->
              <xsl:call-template name="title"/>
              <!-- 集計出力 -->
              <xsl:call-template name="shuukei"/>
              <!-- 個人別内訳出力 -->
              <xsl:call-template name="itemHeader">
                <xsl:with-param name="itemLineNum" select="$itemLineNum"/>
              </xsl:call-template>
              <xsl:call-template name="itemBody">
                <xsl:with-param name="line" select="$startItem"/>
                <xsl:with-param name="end" select="$endItem"/>
              </xsl:call-template>
            </tbody>
          </table>
        </div>
        </section>
      <xsl:call-template name="frontPage">
        <xsl:with-param name="pageNum" select="$pageNum + 1"/>
        <xsl:with-param name="maxPage" select="$maxPage"/>
        <xsl:with-param name="itemLineNum" select="$itemLineNum"/>
      </xsl:call-template>
    </xsl:if>
  </xsl:template>

  <xsl:template name="page">
    <xsl:param name="pageNum"/>
            <tr>
              <!-- <td align="right" colspan="3" style="font-size: 12px"><xsl:value-of select="header/pageNum"/></td> -->
              <td align="right" colspan="3" style="font-size: 12px"><xsl:value-of select="$pageNum"/></td>
              <td align="right" style="font-size: 12px">頁</td>
              <td></td>
            </tr>
  </xsl:template>

  <xsl:template name="oshirase">
            <tr>
              <td></td>
              <td colspan="4" class="oshirase solid" style="height:115px;line-height:11px;">
                <xsl:call-template name="loop">
                  <xsl:with-param name="str" select="header/oshirase"/>
                </xsl:call-template>
              </td>
            </tr>
  </xsl:template>

  <xsl:template name="title">
              <tr>
                <td colspan="34" rowspan="6">　</td>
                <td colspan="13" rowspan="2" class="titleSml"><p class="txtJust"><span>健</span><span>康</span><span>保</span><span>険</span><span>料</span></p></td>
                <td colspan="4" rowspan="6">　</td>
                <td colspan="20" rowspan="6" class="titleBig"><p class="txtJust"><span>増</span><span>減</span><span>内</span><span>訳</span><span>書</span></p></td>
                <td colspan="12"></td>
              </tr>
              <tr>
                <td colspan="12" rowspan="5" align="left" valign="top" class="titleMid"><xsl:value-of select="kaikeiKensain"/></td>
                <td colspan="23" rowspan="2" align="right" class="titleMid"><xsl:value-of select="header/nenkinJimusho1"/></td>
              </tr>
              <tr>
                <td colspan="13" rowspan="2" class="titleSml"><p class="txtJust">厚<span>生</span><span>年</span><span>金</span><span>保</span><span>険</span><span>料</span></p></td>
              </tr>
              <tr>
                <td colspan="23" rowspan="3" align="right" class="titleMid"><xsl:value-of select="header/nenkinJimusho2"/></td>
              </tr>
              <tr>
                <td colspan="13" rowspan="2" class="titleSml"><p class="txtJust"><span>子</span><span>ど</span><span>も</span><span>・</span><span>子</span><span>育</span><span>て</span><span>拠</span><span>出</span><span>金</span></p></td>
              </tr>
              <tr>
              </tr>
              <tr>
                <td colspan="3"><xsl:value-of select="header/sakuseiNendoGengou"/></td>
                <td colspan="2"><xsl:if test="header/sakuseiNendo = '1'">元</xsl:if><xsl:if test="header/sakuseiNendo != '1'"><xsl:value-of select="header/sakuseiNendo"/></xsl:if></td>
                <td colspan="3" style="font-size: 12px">年度</td>
                <td colspan="1">　　</td>
                <td colspan="3"><xsl:value-of select="header/nouhuMokutekiYearGengou"/></td>
                <td colspan="2"><xsl:if test="header/nouhuMokutekiYear = '1'">元</xsl:if><xsl:if test="header/nouhuMokutekiYear != '1'"><xsl:value-of select="header/nouhuMokutekiYear"/></xsl:if></td>
                <td colspan="2">年</td>
                <td colspan="2"><xsl:value-of select="header/nouhuMokutekiMonth"/></td>
                <td colspan="3">月分</td>
                <td colspan="6">事業所名</td>
                <td colspan="1"></td>
                <td colspan="31" align="left"><xsl:value-of select="header/jigyoshoName"/></td>
                <td colspan="10">事業所整理記号</td>
                <td colspan="5"><xsl:value-of select="header/jigyoshoSeiriKigo"/></td>
                <td colspan="7">事業所番号</td>
                <td colspan="4"><xsl:value-of select="header/jigyoshoNum"/></td>
                <td colspan="4">人員</td>
                <td colspan="5"><xsl:value-of select="header/jinInNum"/></td>
                <td colspan="8">免除保険料率</td>
                <td colspan="4"><xsl:value-of select="header/menjyoHokenRyouRate"/></td>
              </tr>
  </xsl:template>

  <xsl:template name="shuukei">
              <tr>
                <td colspan="2" rowspan="9" class="topBtmLftRgt" style="text-align: center">
                  <p>集</p><p>　</p><p>　</p><p>　</p><p>計</p>
                </td>
                <td id="crossingheader" colspan="6" class="topBtmLftRgt"></td>
                <td colspan="13" class="topBtmLftRgt tblTtl">基 本 保 険 料（円）</td>
                <td colspan="14" class="topBtmLftRgt tblTtl">本 月 増 減 額（円）</td>
                <td colspan="14" class="topBtmLftRgt tblTtl">前月までの精算額（円）</td>
                <td colspan="13" class="topBtmLftRgt tblTtl">本 月 充 当 額（円）</td>
                <td colspan="11" class="topBtmLftRgt tblTtl">既 告 知 額（円）</td>
                <td colspan="9" class="topBtmLftRgt tblTtl">告 知 額（円）</td>
                <td colspan="13" class="topBtmLftRgt tblTtl">翌月基本保険料（円）</td>
                <td colspan="11" class="topBtmLftRgt tblTtl">翌月繰越充当額（円）</td>
              </tr>
              <tr>
                <td colspan="6" rowspan="4" class="topBtmLftRgt tblTtl">健康保険料</td>
                <td colspan="2" rowspan="2" class="topBtmLftRgt tblTtl">保</td>
                <td colspan="11" class="topLftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/kihonHokenRyou"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="3" class="topBtm1LftRgt tblTtl">保</td>
                <td colspan="11" class="topBtm1LftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/hongetsuZougenGakuHokenRyou"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="3" class="topBtm1LftRgt tblTtl">保</td>
                <td colspan="11" class="topBtm1LftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/zengetsuMadeSeisanGakuHokenRyou"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="3" rowspan="2" class="topBtmLftRgt tblTtl">充未</td>
                <td colspan="10" class="topLftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/hongetsuJyoutouGakuMiJyutou"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="11" class="topLftRgt"></td>
                <td colspan="9" class="topLftRgt"></td>
                <td colspan="2" rowspan="2" class="topBtmLftRgt tblTtl">保</td>
                <td colspan="11" class="topLftRgt"></td>
                <td colspan="11" class="topLftRgt"></td>
              </tr>
              <tr>
                <td colspan="11" class="btmLftRgt"></td>
                <td colspan="3" class="top1BtmLftRgt tblTtl">賞与</td>
                <td colspan="11" class="top1BtmLftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/hongetsuZougenGakuShouyo"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="3" class="top1BtmLftRgt tblTtl">賞与</td>
                <td colspan="11" class="top1BtmLftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/zengetsuMadeSeisanGakuShouyo"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="10" class="btmLftRgt"></td>
                <td colspan="11" class="lftRgt"></td>
                <td colspan="9" class="lftRgt"></td>
                <td colspan="11" class="btmLftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/yokugetsuKihonHokenRyou"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="11" class="lftRgt"></td>
              </tr>
              <tr>
                <td colspan="2" rowspan="2" class="topBtmLftRgt tblTtl">介</td>
                <td colspan="11" class="topLftRgt amount"><xsl:value-of select="shuukei/kaigoHokenRyou/kihonHokenRyou"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="3" class="topBtm1LftRgt tblTtl">介</td>
                <td colspan="11" class="topBtm1LftRgt amount"><xsl:value-of select="shuukei/kaigoHokenRyou/hongetsuZougenGakuHokenRyou"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="14" class="topLftRgt"></td>
                <td colspan="3" rowspan="2" class="topBtmLftRgt tblTtl">本充</td>
                <td colspan="10" class="topLftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/hongetsuJyoutouGakuTougetsuJyutou"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="11" class="lftRgt"></td>
                <td colspan="9" class="lftRgt"></td>
                <td colspan="2" rowspan="2" class="topBtmLftRgt tblTtl">介</td>
                <td colspan="11" class="topLftRgt"></td>
                <td colspan="11" class="lftRgt"></td>
              </tr>
              <tr>
                <td colspan="11" class="btmLftRgt"></td>
                <td colspan="3" class="top1BtmLftRgt tblTtl">介賞</td>
                <td colspan="11" class="top1BtmLftRgt amount"><xsl:value-of select="shuukei/kaigoHokenRyou/hongetsuZougenGakuShouyo"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="14" class="btmLftRgt"></td>
                <td colspan="10" class="btmLftRgt"></td>
                <td colspan="11" class="btmLftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/kiKokuchiGaku"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="9" class="btmLftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/kokuchiGaku"/></td>
                <td colspan="11" class="btmLftRgt amount"><xsl:value-of select="shuukei/kaigoHokenRyou/yokugetsuKihonHokenRyou"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
                <td colspan="11" class="btmLftRgt amount"><xsl:value-of select="shuukei/kenkouHokenRyou/yokugetsuKurikoshiJyoutouGaku"/><xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text></td>
              </tr>
              <tr>
                <td colspan="6" rowspan="2" class="lRNoPad topBtmLftRgt tblTtl shkLinTtl">厚生年金保険料</td>
                <td colspan="13" class="topLftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/kihonHokenRyou"/></td>
                <td colspan="3" class="topBtm1LftRgt tblTtl">保</td>
                <td colspan="11" class="topBtm1LftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/hongetsuZougenGakuHokenRyou"/></td>
                <td colspan="3" class="topBtm1LftRgt tblTtl">保</td>
                <td colspan="11" class="topBtm1LftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/zengetsuMadeSeisanGakuHokenRyou"/></td>
                <td colspan="3" class="topBtm1LftRgt tblTtl">充未</td>
                <td colspan="10" class="topBtm1LftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/hongetsuJyoutouGakuMiJyutou"/></td>
                <td colspan="11" class="topLftRgt"></td>
                <td colspan="9" class="topLftRgt"></td>
                <td colspan="13" class="topLftRgt"></td>
                <td colspan="11" class="topLftRgt"></td>
              </tr>
              <tr>
                <td colspan="13" class="btmLftRgt"></td>
                <td colspan="3" class="top1BtmLftRgt tblTtl">賞与</td>
                <td colspan="11" class="top1BtmLftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/hongetsuZougenGakuShouyo"/></td>
                <td colspan="3" class="top1BtmLftRgt tblTtl">賞与</td>
                <td colspan="11" class="top1BtmLftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/zengetsuMadeSeisanGakuShouyo"/></td>
                <td colspan="3" class="top1BtmLftRgt tblTtl">本充</td>
                <td colspan="10" class="top1BtmLftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/hongetsuJyoutouGakuTougetsuJyutou"/></td>
                <td colspan="11" class="btmLftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/kiKokuchiGaku"/></td>
                <td colspan="9" class="btmLftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/kokuchiGaku"/></td>
                <td colspan="13" class="btmLftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/yokugetsuKihonHokenRyou"/></td>
                <td colspan="11" class="btmLftRgt amount"><xsl:value-of select="shuukei/kouseiNenkinHokenRyou/yokugetsuKurikoshiJyoutouGaku"/></td>
              </tr>
              <tr>
                <td colspan="6" rowspan="2" class="lRNoPad topBtmLftRgt tblTtl shkLinTtl">子ども・子育て<br />拠 　 出 　 金</td>
                <td colspan="13" class="topLftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/kihonHokenRyou"/></td>
                <td colspan="3" class="topBtm1LftRgt tblTtl">保</td>
                <td colspan="11" class="topBtm1LftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/hongetsuZougenGakuHokenRyou"/></td>
                <td colspan="3" class="topBtm1LftRgt tblTtl">保</td>
                <td colspan="11" class="topBtm1LftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/zengetsuMadeSeisanGakuHokenRyou"/></td>
                <td colspan="3" class="topBtm1LftRgt tblTtl">充未</td>
                <td colspan="10" class="topBtm1LftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/hongetsuJyoutouGakuMiJyutou"/></td>
                <td colspan="11" class="topLftRgt"></td>
                <td colspan="9" class="topLftRgt"></td>
                <td colspan="13" class="topLftRgt"></td>
                <td colspan="11" class="topLftRgt"></td>
              </tr>
              <tr>
                <td colspan="13" class="btmLftRgt"></td>
                <td colspan="3" class="top1BtmLftRgt tblTtl">賞与</td>
                <td colspan="11" class="top1BtmLftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/hongetsuZougenGakuShouyo"/></td>
                <td colspan="3" class="top1BtmLftRgt tblTtl">賞与</td>
                <td colspan="11" class="top1BtmLftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/zengetsuMadeSeisanGakuShouyo"/></td>
                <td colspan="3" class="top1BtmLftRgt tblTtl">本充</td>
                <td colspan="10" class="top1BtmLftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/hongetsuJyoutouGakuTougetsuJyutou"/></td>
                <td colspan="11" class="btmLftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/kiKokuchiGaku"/></td>
                <td colspan="9" class="btmLftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/kokuchiGaku"/></td>
                <td colspan="13" class="btmLftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/yokugetsuKihonHokenRyou"/></td>
                <td colspan="11" class="btmLftRgt amount"><xsl:value-of select="shuukei/kodomoKosodateKyoshutsuKin/yokugetsuKurikoshiJyoutouGaku"/></td>
              </tr>
  </xsl:template>

  <xsl:template name="itemHeader">
    <xsl:param name="itemLineNum"/>
    <xsl:variable name="itemTableLine" select="$itemLineNum + 4"/>
              <tr>
                  <td colspan="2" rowspan="{$itemTableLine}" class="topBtmLftRgt" style="text-align: center">
                  <p>個</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p>
                  <p>人</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p>
                  <p>別</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p>
                  <p>内</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p><p>　</p>
                  <p>訳</p>
                </td>
                <td colspan="6" rowspan="3" class="topBtmLftRgt tblTtl">処理年月日</td>
                <td colspan="4" rowspan="3" class="topBtmLftRgt tblTtl">届　書<br />
                  コード</td>
                <td colspan="5" rowspan="3" class="topBtmLftRgt tblTtl">整理番号</td>
                <td colspan="4" rowspan="3" class="topBtmLftRgt tblTtl">表示</td>
                <td colspan="13" rowspan="3" class="topBtmLftRgt tblTtl">氏　　　　名</td>
                <td colspan="14" class="topBtmLftRgt tblTtl">新</td>
                <td colspan="14" class="topBtmLftRgt tblTtl">旧</td>
                <td colspan="22" class="topBtmLftRgt tblTtl">健　　康　　保　　険　　料</td>
                <td colspan="22" class="topBtmLftRgt tblTtl">厚　生　年　金　保　険　料</td>
              </tr>
              <tr>
                <td colspan="6" rowspan="2" class="topBtmLftRgt tblTtl">発生年月日</td>
                <td colspan="8" class="topBtmLftRgt tblTtl">標準報酬月額</td>
                <td colspan="6" rowspan="2" class="topBtmLftRgt tblTtl">発生年月日</td>
                <td colspan="8" class="topBtmLftRgt tblTtl">標準報酬月額</td>
                <td colspan="10" rowspan="2" class="topBtmLftRgt tblTtl">本 月 増 減 額</td>
                <td colspan="12" class="topBtmLftRgt tblTtl">前月までの精算額</td>
                <td colspan="10" rowspan="2" class="topBtmLftRgt tblTtl">本 月 増 減 額</td>
                <td colspan="12" class="topBtmLftRgt tblTtl">前月までの精算額</td>
              </tr>
              <tr>
                <td colspan="4" class="topBtmLftRgt tblTtl">健保</td>
                <td colspan="4" class="topBtmLftRgt tblTtl">厚年</td>
                <td colspan="4" class="topBtmLftRgt tblTtl">健保</td>
                <td colspan="4" class="topBtmLftRgt tblTtl">厚年</td>
                <td colspan="2" class="topBtmLftRgt tblTtl lRNoPad">月数</td>
                <td colspan="10" class="topBtmLftRgt tblTtl">金　　　額</td>
                <td colspan="2" class="topBtmLftRgt tblTtl lRNoPad">月数</td>
                <td colspan="10" class="topBtmLftRgt tblTtl">金　　　額</td>
              </tr>
              <tr height="18">
                <td colspan="6" class="lftRgt">　</td>
                <td colspan="4" class="lftRgt">　</td>
                <td colspan="5" class="lftRgt">　</td>
                <td colspan="4" class="lftRgt">　</td>
                <td colspan="13" class="lftRgt">　</td>
                <td colspan="6" class="lftRgt">　</td>
                <td colspan="4" class="lftRgt meisaiUnit">千円</td>
                <td colspan="4" class="lftRgt meisaiUnit">千円</td>
                <td colspan="6" class="lftRgt">　</td>
                <td colspan="4" class="lftRgt meisaiUnit">千円</td>
                <td colspan="4" class="lftRgt meisaiUnit">千円</td>
                <td colspan="10" class="lftRgt meisaiUnit">円</td>
                <td colspan="2" class="lftRgt">　</td>
                <td colspan="10" class="lftRgt meisaiUnit">円</td>
                <td colspan="10" class="lftRgt meisaiUnit">円</td>
                <td colspan="2" class="lftRgt">　</td>
                <td colspan="10" class="lftRgt meisaiUnit">円</td>
              </tr>
  </xsl:template>

  <xsl:template name="itemBody">
    <xsl:param name="line" select="1"/>
    <xsl:param name="end"/>
    <xsl:if test="$end &gt;= $line">
      <xsl:variable name="contents" select="kojinbetsuUchiwake[$line]"/>
      <xsl:variable name="tdClassMid">
        <xsl:choose>
          <xsl:when test="$end = $line">btmLftRgt</xsl:when>
          <xsl:otherwise>lftRgt</xsl:otherwise>
        </xsl:choose>
      </xsl:variable>
      <xsl:variable name="tdClassRight">
        <xsl:choose>
          <xsl:when test="$end = $line">btmLftRgt</xsl:when>
          <xsl:otherwise>lftRgt</xsl:otherwise>
        </xsl:choose>
      </xsl:variable>
              <tr height="18">
                <td colspan="6">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/> uchiwakeYmd</xsl:attribute>
                  <xsl:value-of select="$contents/shoriYMD"/>
                </td>
                <td colspan="4">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/> todokeshoCode</xsl:attribute>
                  <xsl:value-of select="$contents/todokeshoCode"/>
                </td>
                <td colspan="5">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/> seiriNum</xsl:attribute>
                  <xsl:value-of select="$contents/seiriNum"/>
                </td>
                <td colspan="4">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/> hyouji</xsl:attribute>
                  <xsl:call-template name="halfSpace">
                    <xsl:with-param name="str" select="$contents/hyouji"/>
                  </xsl:call-template>
                </td>
                <td colspan="13">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/> shimei</xsl:attribute>
                  <xsl:value-of select="$contents/shimei"/>
                </td>
                <td colspan="6">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/> uchiwakeYmd</xsl:attribute>
                  <xsl:value-of select="$contents/hyoujyunHoushuuGetsuGakuNew/hasseiYMD"/>
                </td>
                <td colspan="4">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/></xsl:attribute>
                  <xsl:call-template name="halfSpace">
                    <xsl:with-param name="str" select="$contents/hyoujyunHoushuuGetsuGakuNew/getsuGakuKenpo"/>
                  </xsl:call-template>
                </td>
                <td colspan="4">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/></xsl:attribute>
                  <xsl:value-of select="$contents/hyoujyunHoushuuGetsuGakuNew/getsuGakuKounen"/>
                </td>
                <td colspan="6">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/> uchiwakeYmd</xsl:attribute>
                  <xsl:value-of select="$contents/hyoujyunHoushuuGetsuGakuOld/hasseiYMD"/>
                </td>
                <td colspan="4">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/></xsl:attribute>
                  <xsl:value-of select="$contents/hyoujyunHoushuuGetsuGakuOld/getsuGakuKenpo"/>
                </td>
                <td colspan="4">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/></xsl:attribute>
                  <xsl:value-of select="$contents/hyoujyunHoushuuGetsuGakuOld/getsuGakuKounen"/>
                </td>
                <td colspan="10">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/></xsl:attribute>
                  <xsl:call-template name="halfSpace">
                    <xsl:with-param name="str" select="$contents/kenKouHokenRyou/hongetsuGaku"/>
                    <xsl:with-param name="single" select="1"/>
                  </xsl:call-template>
                </td>
                <td colspan="2">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/> monthNum</xsl:attribute>
                  <xsl:value-of select="$contents/kenKouHokenRyou/zengetsuIzenMonth"/>
                </td>
                <td colspan="10">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/></xsl:attribute>
                  <xsl:call-template name="halfSpace">
                    <xsl:with-param name="str" select="$contents/kenKouHokenRyou/zengetsuIzenKingaku"/>
                    <xsl:with-param name="single" select="1"/>
                  </xsl:call-template>
                </td>
                <td colspan="10">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/></xsl:attribute>
                  <xsl:call-template name="halfSpace">
                    <xsl:with-param name="str" select="$contents/kouseiNenkinHokenRyou/hongetsuGaku"/>
                    <xsl:with-param name="single" select="1"/>
                  </xsl:call-template>
                </td>
                <td colspan="2">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassMid"/> monthNum</xsl:attribute>
                  <xsl:value-of select="$contents/kouseiNenkinHokenRyou/zengetsuIzenMonth"/>
                </td>
                <td colspan="10">
                  <xsl:attribute name='class'><xsl:value-of select="$tdClassRight"/></xsl:attribute>
                  <xsl:call-template name="halfSpace">
                    <xsl:with-param name="str" select="$contents/kouseiNenkinHokenRyou/zengetsuIzenKingaku"/>
                    <xsl:with-param name="single" select="1"/>
                  </xsl:call-template>
                </td>
              </tr>
      <xsl:call-template name="itemBody">
        <xsl:with-param name="line" select="$line + 1"/>
        <xsl:with-param name="end" select="$end"/>
      </xsl:call-template>
    </xsl:if>
  </xsl:template>

  <xsl:template name="backPage">
    <xsl:if test="uragamiFlg = 'true'">
        <section class="pages">
        <div class="ura">
          <table class="ura" cellspacing="0" cellpadding="0">
            <colgroup>
              <col span="2" width="15px" />
              <col span="42" width="10px" />
              <col span="2" width="10px" />
              <col span="2" width="15px" />
              <col span="42" width="10px" />
              <col span="2" width="10px" />
              <col span="28" width="10px" />
            </colgroup>
            <tr>
              <td colspan="9"></td>
              <td colspan="11" class="title_left4"><p class="txtJust"><span>健</span><span>康</span><span>保</span><span>険</span><span>料</span></p></td>
              <td colspan="1" rowspan="3"></td>
              <td colspan="14" rowspan="3" class="title_left3">増減内訳書のみかた</td>
              <td colspan="9"></td>
              <td colspan="2">　</td>
              <td rowspan="3" class="normalL_TR">3</td>
              <td colspan="43" rowspan="3" class="normalL_TL">.「個人別内訳」欄には、健康保険料と厚生年金保険料別に被保険者個人ごとの異動内容をもとに算出した増減額を記入してあります。被保険者賞与支払届に関する「個人別内訳」欄は処理年月日及び賞与支払年月日ごとに集計して記入してあります。</td>
              <td colspan="2"></td>
              <td colspan="28" class="title">届書コード一覧表</td>
            </tr>
            <tr>
              <td colspan="9"></td>
              <td colspan="11" class="title_left4"><p class="txtJust"><span>厚</span><span>生</span><span>年</span><span>金</span><span>保</span><span>険</span><span>料</span></p></td>
              <td colspan="9"></td>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalL_C allline">届書名</td>
              <td colspan="3" class="normalSS_C lRnoPad allline">届書<br />コード</td>
              <td colspan="11" class="normalL_C allline">届書名</td>
              <td colspan="3" class="normalSS_C lRnoPad allline">届書<br />コード</td>
            </tr>
            <tr>
              <td colspan="9"></td>
              <td colspan="11" class="title_left4"><p class="txtJust"><span>子</span><span>ど</span><span>も</span><span>・</span><span>子</span><span>育</span><span>て</span><span>拠</span><span>出</span><span>金</span></p></td>
              <td colspan="9"></td>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" rowspan="2" class="normalSM_C linetlr">
                <p class="txtJust"><span>資</span><span>格</span><span>取</span><span>得</span><span>届</span></p>
                <p class="txtJust"><span>厚</span><span>年</span><span>取</span><span>得</span><span>届</span></p>
                <br />
                <p class="txtJust"><span>資</span><span>格</span><span>取</span><span>得</span><span>訂</span><span>正</span><span>届</span></p>
              </td>
              <td colspan="3" rowspan="2" class="normalS_C linelr">200<br /> 223<br /><br />2008</td>
              <td colspan="11" class="normalSM_C linetlr">
                <p class="txtJust"><span>種</span><span>別</span><span>変</span><span>更</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linetlr">203</td>
            </tr>
            <tr>
              <td colspan="44"></td>
              <td colspan="2">　</td>
              <td colspan="2" class="normalL_TR linetlb">(1)</td>
              <td colspan="8" class="normalL_TL linetrb lRNoPad">処理年月日</td>
              <td colspan="34" class="normalL_TL allline">「処理年月日」欄は年金事務所で事務処理上使用する欄です。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelrb">
                <p class="txtJust"><span>種</span><span>別</span><span>変</span><span>更</span><span>取</span><span>消</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linelrb">2039</td>
            </tr>
            <tr>
              <td rowspan="3" class="normalL_TR">1</td>
              <td colspan="43" rowspan="3" class="normalL_TL">.    標題の下には、年度、年月日、事業所名称、年金事務所名、事業所整理記号、事業所番号、人員及び頁を記入してあります。なお、事業所名等が長い時は25字まで記入してあります。また、人員には保険料計算時の現存被保険者数(健保法第118条該当者、厚年法適用除外者、産前産後休業取得者、育児休業取得者を含む。)を記入してあります。</td>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="2" class="normalL_TR linetlb">(2)</td>
              <td colspan="8" rowspan="2" class="normalL_TL linetrb lRNoPad">届書コード</td>
              <td colspan="34" rowspan="2" class="normalL_TL allline">届書名を3桁又は4桁の数字で表してあります。（右記の「届書コード一覧表」を参照）</td>
              <td colspan="2"></td>
              <td colspan="2" rowspan="2" align="right" class="spnBlnkt linel">[</td>
              <td colspan="7" rowspan="2" class="normalSM_C">
                <p class="txtJust"><span>種</span><span>別</span><span>訂</span><span>正</span></p>
                <p class="txtJust"><span>月</span><span>額</span><span>訂</span><span>正</span></p>
                <p class="txtJust"><span>取</span><span>得</span><span>年</span><span>月</span><span>日</span><span>訂</span><span>正</span></p>
              </td>
              <td colspan="2" rowspan="2" align="left" class="spnBlnkt liner">]</td>
              <td colspan="3" rowspan="2" class="linelr"></td>
              <td colspan="11" rowspan="2" class="normalSM_C linetlr">
                  <p class="txtJust"><span>健</span><span>保</span><span>法</span><span>第</span><span>118</span><span>条</span><span>第</span><span>1</span><span>項</span></p>
                  <p class="txtJust"><span>該</span><span>当</span><span>、</span><span>不</span><span>該</span><span>当</span><span>届</span></p>
              </td>
              <td colspan="3" rowspan="2" class="normalS_C linetlr">204</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" class="normalL_TR linetlb">(3)</td>
              <td colspan="8" class="normalL_TL linetrb lRNoPad">整理番号</td>
              <td colspan="34" class="normalL_TL allline">被保険者整理番号を記入してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelr">
                <p class="txtJust"><span>資</span><span>格</span><span>取</span><span>得</span><span>取</span><span>消</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linelr">2009</td>
              <td colspan="11" rowspan="2" class="normalSM_C linelrb">
                <p class="txtJust"><span>健</span><span>保</span><span>法</span><span>第</span><span>118</span><span>条</span><span>第</span><span>1</span><span>項</span></p>
                <p class="txtJust"><span>該</span><span>当</span><span>、</span><span>不</span><span>該</span><span>当</span><span>取</span><span>消</span><span>届</span></p>
              </td>
              <td colspan="3" rowspan="2" class="normalS_C linelrb">2049</td>
            </tr>
            <tr>
              <td colspan="44"></td>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="6" class="normalL_TR linetlb">(4)</td>
              <td colspan="8" rowspan="6" class="normalL_TL linetrb lRNoPad">表示</td>
              <td colspan="2" class="normalL_TR linetl">①</td>
              <td colspan="2" class="normalL_TR linet">＃</td>
              <td colspan="2" class="normalL_TL linet">：</td>
              <td colspan="28" class="normalL_TL linetr">「随時保険料」の対象となった事を示してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelrb">
                <p class="txtJust"><span>厚</span><span>年</span><span>取</span><span>得</span><span>取</span><span>消</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linelrb">2239</td>
            </tr>
            <tr>
              <td rowspan="4" class="normalL_TR">2</td>
              <td colspan="43" rowspan="4" class="normalL_TL">.    「集計」欄には、「個人別内訳」欄において算出した健康保険料、厚生年金保険料別増減額、厚生年金保険料の算出基礎となった標準報酬月額及び標準賞与額をもとに算出した子ども・子育て拠出金（以下「拠出金」という。）の増減額及び過誤納付額による超過納付額又は不足納付額を調整した場合の調整額等、告知額の算出基礎を記入してあります。また、「集計」欄の健康保険料「介」欄には再掲した介護保険料を記入してあります。</td>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="2" class="normalL_TR linel">②</td>
              <td colspan="2" rowspan="2" class="normalL_TR">１</td>
              <td colspan="2" rowspan="2" class="normalL_TL">：</td>
              <td colspan="28" rowspan="2" class="normalL_TL liner">同一月内の資格取得、資格喪失を処理した場合を示してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linetlr">
                <p class="txtJust"><span>資</span><span>格</span><span>喪</span><span>失</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linetlr">201</td>
              <td colspan="11" rowspan="2" class="normalSM_C allline">
                <p class="txtJust"><span>厚</span><span>生</span><span>年</span><span>金</span><span>基</span><span>金</span></p>
                <p class="txtJust"><span>加</span><span>入</span><span>脱</span><span>退</span><span>処</span><span>理</span><span>票</span></p>
              </td>
              <td colspan="3" rowspan="2" class="normalS_C allline">107</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelrb">
                <p class="txtJust"><span>資</span><span>格</span><span>喪</span><span>失</span><span>取</span><span>消</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linelrb">2019</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" class="normalL_TR linel">③</td>
              <td colspan="2" class="normalL_TR">２</td>
              <td colspan="2" class="normalL_TL">：</td>
              <td colspan="28" class="normalL_TL liner">厚生年金保険法適用除外者を示してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" rowspan="6" class="normalSM_C allline">
                <p class="txtJust"><span>月</span><span>額</span><span>変</span><span>更</span><span>届</span></p>
                <p class="txtJust"><span>育</span><span>児</span><span>休</span><span>業</span><span>等</span><span>終</span><span>了</span><span>時</span></p>
                <p class="txtJust"><span>報</span><span>酬</span><span>月</span><span>額</span><span>変</span><span>更</span><span>届</span></p>
                <p class="txtJust"><span>産</span><span>前</span><span>産</span><span>後</span><span>休</span><span>業</span><span>終</span><span>了</span><span>時</span></p>
                <p class="txtJust"><span>報</span><span>酬</span><span>月</span><span>額</span><span>変</span><span>更</span><span>届</span></p>
                <p class="txtJust"><span>月</span><span>額</span><span>変</span><span>更</span><span>取</span><span>消</span><span>届</span></p>
                <p class="txtJust"><span>育</span><span>児</span><span>休</span><span>業</span><span>等</span><span>終</span><span>了</span><span>時</span></p>
                <p class="txtJust"><span>報</span><span>酬</span><span>月</span><span>額</span><span>変</span><span>更</span><span>届</span><span>(</span><span>取</span><span>消</span><span>)</span></p>
                <p class="txtJust"><span>産</span><span>前</span><span>産</span><span>後</span><span>休</span><span>業</span><span>終</span><span>了</span><span>時</span></p>
                <p class="txtJust"><span>報</span><span>酬</span><span>月</span><span>額</span><span>変</span><span>更</span><span>届</span><span>(</span><span>取</span><span>消</span><span>)</span></p>
              </td>
              <td colspan="3" rowspan="6" class="normalS_C allline">
                221<br />
                <br />
                <br />
                <br />
                <br />
                2219<br />
                <br />
                <br />
                <br />
                <br /></td>
              <td colspan="11" class="lineb normalSM_C allline">
                <p class="txtJust"><span>管</span><span>掌</span><span>区</span><span>分</span><span>変</span><span>更</span><span>処</span><span>理</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C allline">106</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" class="normalL_TR linel">④</td>
              <td colspan="2" class="normalL_TR">３</td>
              <td colspan="2" class="normalL_TL">：</td>
              <td colspan="28" class="normalL_TL liner">健康保険法適用除外者を示してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C allline">
                <p class="txtJust"><span>所</span><span>在</span><span>地</span><span>変</span><span>更</span><span>届</span><span>(</span><span>管</span><span>轄</span><span>外</span><span>)</span></p>
              </td>
              <td colspan="3" class="normalS_C allline">110</td>
            </tr>
            <tr>
              <td colspan="2" rowspan="3" class="normalL_TR linetlb">(1)</td>
              <td colspan="8" rowspan="3" class="normalL_TL linetrb">基本保険料</td>
              <td colspan="34" rowspan="3" class="normalL_TL allline">前月末現在の保険料及び拠出金を記入してあります。はじめて健康保険法又は厚生年金保険法の規定による適用事業所となった場合、その月分の基本保険料（基本拠出金）は「0」円です。</td>
              <td colspan="2">　</td>
              <td colspan="2" class="normalL_TR linelb">⑤</td>
              <td colspan="2" class="normalL_TR lineb">４</td>
              <td colspan="2" class="normalL_TL lineb">：</td>
              <td colspan="28" class="normalL_TL linerb">介護保険料徴収者を示してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C allline">
                <p class="txtJust"><span>事</span><span>業</span><span>開</span><span>始</span><span>年</span><span>月</span><span>日</span><span>訂</span><span>正</span></p>
              </td>
              <td colspan="3" class="normalS_C allline">113</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="7" class="normalL_TR linetlb">(5)</td>
              <td colspan="8" rowspan="7" class="normalL_TL linetrb lRNoPad">「新」 及び<br />「旧」 の欄</td>
              <td colspan="2" rowspan="3" class="normalL_TR linetl">①</td>
              <td colspan="7" rowspan="3" class="normalL_TL lRNoPad linet">発生年月日</td>
              <td colspan="1" rowspan="3" class="normalL_TL lRNoPad linet">：</td>
              <td colspan="24" rowspan="3" class="normalL_TL linetr">資格取得年月日等事実の生じた年月日を「新」欄に記入してあります。発生年月日の変更(訂正)があるときは、変更(訂正)後の年月日を「新」欄に、変更(訂正)前の年月日を「旧」欄に記入し、また、取消の場合は「新」欄に記入してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C allline">
                <p class="txtJust"><span>保</span><span>険</span><span>料</span><span>調</span><span>整</span><span>伺</span></p>
              </td>
              <td colspan="3" class="normalS_C allline">505</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linetlr">
                <p class="txtJust"><span>育</span><span>児</span><span>休</span><span>業</span><span>取</span><span>得</span><span>者</span></p>
                <p class="txtJust"><span>終</span><span>了</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linelr">264</td>
            </tr>
            <tr>
              <td colspan="2" rowspan="4" class="normalL_TR linetlb">(2)</td>
              <td colspan="8" rowspan="4" class="normalL_TL linetrb">本月増減額</td>
              <td colspan="34" rowspan="4" class="normalL_TL allline">「個人別内訳」欄の「本月増減額」欄の金額の合計額を記入してあります。<br />
                (拠出金については、「個人別内訳」欄による厚生年金保険本月増減額の算出基礎となった標準報酬月額をもとに算出した額の合計。）<br />
                「健康保険料」欄、「厚生年金保険料」欄及び「子ども・子育て拠出金」欄の「賞与（介賞)」欄には、賞与保険料を保険料の別掲で記入してあります。</td>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelr">
                <p class="txtJust"><span>産</span><span>前</span><span>産</span><span>後</span><span>休</span><span>業</span><span>取</span><span>得</span><span>者</span></p>
                <p class="txtJust"><span>変</span><span>更</span><span>（</span><span>終</span><span>了</span><span>）</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linelr">274</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="4" class="normalL_TR linelb">②</td>
              <td colspan="7" rowspan="4" class="normalL_TL lineb lRNoPad">標準報酬月額</td>
              <td colspan="1" rowspan="4" class="normalL_TL lineb lRNoPad">：</td>
              <td colspan="24" rowspan="4" class="normalL_TL linerb">発生年月日現在における標準報酬月額を健康保険と厚生年金保険別に記入してあります。賞与保険料の増減の場合は、標準賞与額を記入してあります。標準報酬月額に変更（訂正）があるときは、変更（訂正）後の月額を「新」欄に、変更（訂正）前の月額を「旧」欄に記入してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linetlr">
                <p class="txtJust"><span>算</span><span>定</span><span>基</span><span>礎</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linetlr">225</td>
              <td colspan="11" class="normalSM_C linelr">
                <p class="txtJust"><span>育</span><span>児</span><span>休</span><span>業</span><span>取</span><span>得</span></p>
                <p class="txtJust"><span>満</span><span>了</span><span>者</span></p>
              </td>
              <td colspan="3" class="normalS_C linelr">2642</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelrb">
                <p class="txtJust"><span>算</span><span>定</span><span>基</span><span>礎</span><span>取</span><span>消</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linelrb">2259</td>
              <td colspan="11" class="normalSM_C linelr">
                <p class="txtJust"><span>産</span><span>前</span><span>産</span><span>後</span><span>休</span><span>業</span><span>保</span><span>険</span><span>料</span></p>
                <p class="txtJust"><span>免</span><span>除</span><span>期</span><span>間</span><span>満</span><span>了</span></p>
              </td>
              <td colspan="3" class="normalS_C linelr">2742</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linetlr">
                <p class="txtJust"><span>育</span><span>児</span><span>休</span><span>業</span><span>等</span><span>取</span><span>得</span><span>者</span></p>
                <p class="txtJust"><span>申</span><span>出</span><span>書</span></p>
              </td>
              <td colspan="3" class="normalS_C linetlr">263</td>
              <td colspan="11" rowspan="2" class="normalSM_C linelr">
                <p class="txtJust"><span>他</span><span>の</span><span>届</span><span>書</span><span>に</span><span>よ</span><span>る</span></p>
                <p class="txtJust"><span>育</span><span>児</span><span>休</span><span>業</span></p>
                <p class="txtJust"><span>取</span><span>得</span><span>者</span><span>の</span><span>終</span><span>了</span></p>
              </td>
              <td colspan="3" rowspan="2" class="normalS_C linelr">2643</td>
            </tr>
            <tr>
              <td colspan="2" rowspan="6" class="normalL_TR linetlb">(3)</td>
              <td colspan="8" rowspan="6" class="normalL_TL linetrb">前月までの精算額</td>
              <td colspan="34" rowspan="6" class="normalL_TL allline">「個人別内訳」欄の「前月までの精算額」欄の金額の合計額を記入してあります。<br />
                なお、端数処理した結果は、納付目的年月明細の遡及訂正額をご参照ください。<br />
                (拠出金については、「個人別内訳」欄による厚生年金保険の前月までの精算額の算出基礎となった標準報酬月額をもとに算出した額の合計。)<br />
                「健康保険料」欄、「厚生年金保険料」欄及び「子ども・子育て拠出金」欄の「賞与」欄には、賞与保険料を保険料の再掲で記入してあります。</td>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelr">
                <p class="txtJust"><span>産</span><span>前</span><span>産</span><span>後</span><span>休</span><span>業</span><span>取</span><span>得</span><span>者</span></p>
                <p class="txtJust"><span>申</span><span>出</span><span>書</span></p>
              </td>
              <td colspan="3" class="normalS_C linelr">273</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="8" class="normalL_TR linetlb">(6)</td>
              <td colspan="8" rowspan="8" class="normalL_TL linetrb lRNoPad">「健康保険料」及び「厚生年金保険料」の欄</td>
              <td colspan="2" rowspan="2" class="normalL_TR linetl">①</td>
              <td colspan="7" rowspan="2" class="normalL_TL lRNoPad linet">本月増減額</td>
              <td colspan="1" rowspan="2" class="normalL_TL lRNoPad linet">：</td>
              <td colspan="24" rowspan="2" class="normalL_TL linetr">当月分の増減額（標準報酬月額（又は標準賞与額）×保険料率）を、増のときは符号なしで、減のときは「－」を付して記入してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelr">
                <p class="txtJust"><span>育</span><span>児</span><span>休</span><span>業</span><span>取</span><span>得</span><span>者</span></p>
                <p class="txtJust"><span>申</span><span>出</span><span>書</span><span>（</span><span>取</span><span>消</span><span>）</span></p>
              </td>
              <td colspan="3" class="normalS_C linelr">2639</td>
              <td colspan="11" rowspan="2" class="normalSM_C linelr">
                <p class="txtJust"><span>他</span><span>の</span><span>届</span><span>出</span><span>に</span><span>よ</span><span>る</span></p>
                <p class="txtJust"><span>産</span><span>前</span><span>産</span><span>後</span><span>休</span><span>業</span><span>保</span><span>険</span><span>料</span></p>
                <p class="txtJust"><span>免</span><span>除</span><span>の</span><span>終</span><span>了</span></p>
              </td>
              <td colspan="3" rowspan="2" class="normalS_C linelr">2743</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelrb">
                <p class="txtJust"><span>産</span><span>前</span><span>産</span><span>後</span><span>休</span><span>業</span><span>取</span><span>得</span><span>者</span></p>
                <p class="txtJust"><span>申</span><span>出</span><span>書</span><span>（</span><span>取</span><span>消</span><span>）</span></p>
              </td>
              <td colspan="3" class="normalS_C linelrb">2739</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="2" class="normalL_TR linel">②</td>
              <td colspan="7" rowspan="2" class="normalL_TL lRNoPad">前月までの精算額の「月数」欄</td>
              <td colspan="1" rowspan="2" class="normalL_TL lRNoPad">：</td>
              <td colspan="24" rowspan="2" class="normalL_TL liner">発生年月日から当月分の前月までの遡及月数分を記入してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linetlr">
                <p class="txtJust"><span>被</span><span>保</span><span>険</span><span>者</span><span>賞</span><span>与</span></p>
                <p class="txtJust"><span>支</span><span>払</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linetlr">265</td>
              <td colspan="11" class="normalSM_C linelr">
                <p class="txtJust"><span>育</span><span>児</span><span>休</span><span>業</span><span>等</span><span>取</span><span>得</span><span>者</span></p>
                <p class="txtJust"><span>終</span><span>了</span><span>届</span><span>（</span><span>取</span><span>消</span><span>）</span></p>
              </td>
              <td colspan="3" class="normalS_C  linelr">2649</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelrb">
                <p class="txtJust"><span>被</span><span>保</span><span>険</span><span>者</span><span>賞</span><span>与</span></p>
                <p class="txtJust"><span>支</span><span>払</span><span>取</span><span>消</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linelrb">2659</td>
              <td colspan="11" class="normalSM_C linelrb">
                <p class="txtJust"><span>産</span><span>前</span><span>産</span><span>後</span><span>休</span><span>業</span><span>期</span><span>間</span></p>
                <p class="txtJust"><span>終</span><span>了</span><span>取</span><span>消</span></p>
              </td>
              <td colspan="3" class="normalS_C linelrb">2749</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="4" class="normalL_TR linelb">③</td>
              <td colspan="7" rowspan="4" class="normalL_TL lRNoPad lineb">前月までの精算額の「金額」欄</td>
              <td colspan="1" rowspan="4" class="normalL_TL lRNoPad lineb">：</td>
              <td colspan="24" rowspan="4" class="normalL_TL linerb">発生年月日から当月分の前月までの遡及月数分の増減額（標準報酬月額×月数×保険料率）又は（標準賞与額×保険料率）を、増のときは符号なしで、減のときは「－」を付して記入してあります。なお、端数処理した結果は、納付目的年月明細の遡及訂正額として記入してあります。</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linetlr">
                <p class="txtJust"><span>生</span><span>年</span><span>月</span><span>日</span><span>訂</span><span>正</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linetlr">209</td>
              <td colspan="11" class="normalSM_C linetlr">
                <p class="txtJust"><span>介</span><span>護</span><span>保</span><span>険</span><span>適</span><span>用</span><span>除</span><span>外</span><span>等</span></p>
                <p class="txtJust"><span>該</span><span>当</span><span>・</span><span>不</span><span>該</span><span>当</span><span>届</span></p>
              </td>
              <td colspan="3" class="normalS_C linetlr">226</td>
            </tr>
            <tr>
              <td colspan="2" rowspan="3" class="normalL_TR linetlb">(4)</td>
              <td colspan="8" rowspan="3" class="normalL_TL linetrb">本月充当額</td>
              <td colspan="34" rowspan="3" class="normalL_TL allline">上段「充未」欄には前月の増減内訳書の「翌月繰越充当額」と前月定期保険料計算後に発生した充当未済額の合計額を記入してあります。また、下段の「本充」欄には当月分に充当した充当額を記入してあります。</td>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="11" class="normalSM_C linelrb">
                <p class="txtJust"><span>介</span><span>護</span><span>保</span><span>険</span><span>開</span><span>始</span><span>終</span><span>了</span></p>
                <p class="txtJust"><span>年</span><span>齢</span><span>到</span><span>達</span><span>者</span></p>
              </td>
              <td colspan="3" class="normalS_C linelrb">227</td>
              <td colspan="11" class="normalSM_C linelrb">
                <p class="txtJust"><span>介</span><span>護</span><span>保</span><span>険</span><span>適</span><span>用</span><span>除</span><span>外</span><span>等</span></p>
                <p class="txtJust"><span>該</span><span>当</span><span>・</span><span>不</span><span>該</span><span>当</span><span>届</span><span>(</span><span>取</span><span>消</span><span>)</span></p>
              </td>
              <td colspan="3" class="normalS_C linelrb">2269<br /></td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="28"></td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td class="title" colspan="28">厚生年金保険被保険者種別一覧表</td>
            </tr>
            <tr>
              <td colspan="2" rowspan="3" class="normalL_TR linetlb">(5)</td>
              <td colspan="8" rowspan="3" class="normalL_TL linetrb">既告知額</td>
              <td colspan="34" rowspan="3" class="normalL_TL allline">増減内訳書の告知額以前の告知額を記入してあります。<br />
                ただし、その告知額計算において「負」となった時は、納入告知書は発行しませんが、「-」で出力してあります。</td>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="11" class="normalL_TR linetlb">(7)</td>
              <td colspan="8" rowspan="11" class="normalL_TL linetrb lRNoPad">賞与保険料（氏名欄に賞与支払年月日が出力）の場合</td>
              <td colspan="2" rowspan="2" class="normalL_TR linetl">①</td>
              <td colspan="7" rowspan="2" class="normalL_TL lRNoPad linet">「新・発生年月日」欄</td>
              <td colspan="1" rowspan="2" class="normalL_TL lRNoPad linet">：</td>
              <td colspan="24" rowspan="2" class="normalL_TL linetr">賞与保険料の計算の対象となった科目（種別）を記入してあります。（右記の「厚生年金保険被保険者種別一覧表」を参照）</td>
              <td colspan="2"></td>
              <td colspan="5" rowspan="2" class="normalL_C allline">厚年1種</td>
              <td colspan="23" rowspan="2" class="normalL_CL linetrb">男子である被保険者</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="3" class="normalL_TR linel">②</td>
              <td colspan="7" rowspan="3" class="normalL_TL lRNoPad">「新・健保標準報酬月額」欄</td>
              <td colspan="1" rowspan="3" class="normalL_TL lRNoPad">：</td>
              <td colspan="24" rowspan="3" class="normalL_TL liner">「＃」(随時保険料の対象となったことを示す。)及び「＠」（健保法第118条該当被保険者、産前産後休業取得者又は育児休業該当者を含むことを示す。）を出力してあります。</td>
              <td colspan="2"></td>
              <td colspan="5" rowspan="2" class="normalL_C linelrb">厚年2種</td>
              <td colspan="23" rowspan="2" class="normalL_CL linerb">女子である被保険者</td>
            </tr>
            <tr>
              <td colspan="2" rowspan="4" class="normalL_TR linetlb">(6)</td>
              <td colspan="8" rowspan="4" class="normalL_TL linetrb">告知額</td>
              <td colspan="34" rowspan="4" class="normalL_TL allline">「(1)基本保険料±(2)本月増減額±(3)前月までの精算額-(4)本月充当額-(5)既告知額」により算出された納入告知書の保険料及び拠出金を記入してあります。なお、健康保険料、厚生年金保険料及び子ども・子育て拠出金のそれぞれの金額に告知すべき金額のない場合は「0」を記入してあります。この場合、納入告知書は発行しません。</td>
              <td colspan="2">　</td>
              <td colspan="2"></td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="5" rowspan="2" class="normalL_C linelrb">厚年3種</td>
              <td colspan="23" rowspan="2" class="normalL_CL linerb">坑内員または船員である被保険者</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="2" class="normalL_TR linel">③</td>
              <td colspan="7" rowspan="2" class="normalL_TL lRNoPad">「健康保険料本月増減額」欄</td>
              <td colspan="1" rowspan="2" class="normalL_TL lRNoPad">：</td>
              <td colspan="24" rowspan="2" class="normalL_TL liner">科目（種別）ごとの総支払い人数（届書処理件数）が記入してあります。</td>
              <td colspan="2"></td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="5" rowspan="2" class="normalL_C linelrb">厚年5種</td>
              <td colspan="23" rowspan="2" class="normalL_CL linerb">男子である被保険者であって、厚生年金基金の加入者であるもの</td>
            </tr>
            <tr>
              <td colspan="2" rowspan="2" class="normalL_TR linetlb">(7)</td>
              <td colspan="8" rowspan="2" class="normalL_TL linetrb">翌月基本保険料</td>
              <td colspan="34" rowspan="2" class="normalL_TL allline">「(1)基本保険料±(2)本月増減額（「賞与」を除く）」により算出し、翌月分の基本保険料として使用される金額を記入してあります。</td>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="2" class="normalL_TR linel">④</td>
              <td colspan="7" rowspan="2" class="normalL_TL lRNoPad">「健康保険料前月までの精算額」欄</td>
              <td colspan="1" rowspan="2" class="normalL_TL lRNoPad">：</td>
              <td colspan="24" rowspan="2" class="normalL_TL liner">科目（種別）ごとの標準賞与額の合計が記入してあります。</td>
              <td colspan="2"></td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="5" rowspan="2" class="normalL_C linelrb">厚年6種</td>
              <td colspan="23" rowspan="2" class="normalL_CL linerb">女子である被保険者であって、厚生年金基金の加入者であるもの</td>
            </tr>
            <tr>
              <td colspan="2" rowspan="3" class="normalL_TR linetlb">(8)</td>
              <td colspan="8" rowspan="3" class="normalL_TL linetrb">翌月繰越充当額</td>
              <td colspan="34" rowspan="3" class="normalL_TL allline">上記(3)の「前月までの精算額」が負数の場合であって「基本保険料±本月増減額」により算出された額を超過する場合、及び上記(4)により当月分の保険料及び拠出金に充当しきれない額（充当未済額）があった場合にその額を合算して記入してあります。</td>
              <td colspan="2">　</td>
              <td colspan="2" rowspan="2" class="normalL_TR linelb">⑤</td>
              <td colspan="7" rowspan="2" class="normalL_TL lRNoPad lineb">「厚生年金保険料」欄</td>
              <td colspan="1" rowspan="2" class="normalL_TL lRNoPad lineb">：</td>
              <td colspan="24" rowspan="2" class="normalL_TL linerb">当月分及び前月以前分の賞与保険料の合計額が記入してあります。</td>
              <td colspan="2"></td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="2"></td>
              <td colspan="5" rowspan="2" class="normalL_C linelrb">厚年7種</td>
              <td colspan="23" rowspan="2" class="normalL_CL linerb">坑内員または船員である被保険者であって、厚生年金基金の加入者であるもの</td>
            </tr>
            <tr>
              <td colspan="2">　</td>
              <td colspan="44"></td>
              <td colspan="2"></td>
            </tr>
            <tr>
              <td colspan="44"></td>
              <td colspan="2">　</td>
              <td class="normalL_TR">4</td>
              <td colspan="43" class="normalL_TL">. 記載内容についてわからないことがあるときは、管轄の年金事務所に照会してください。</td>
              <td colspan="2"></td>
            </tr>
          </table>
        </div>
        </section>
    </xsl:if>
  </xsl:template>

  <xsl:template name="htmlHeader">
      <head>
        <META http-equiv="X-UA-Compatible" content="IE=11" />
        <title>増減内訳書</title>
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
              /*vertical-align: baseline; */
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
            font-family: "Yu Mincho", serif;
          }
          @pages {
            size: A4 landscape;
            margin: 0mm;
          }
          .pages {  /* A4横 */
            /* width: 251mm; */
            /* height: 172mm; */
            box-sizing:border-box;
            /* padding: 20mm; */
            page-break-after: always;
          }
          .pages:last-child {
            page-break-after: auto;
          }
          /* 空のセルに斜線を引く 透明ー黒黒ー透明 */
          table.base td#crossingheader {
              background-image: linear-gradient(6deg, transparent 47%, black 47%, black 51%, transparent 51%, transparent); /* 右下がりの斜線 */
              font-size: 12px;
              text-align: center;
          }
          table.base {
              border-collapse: collapse;
              font-size: 12px;
              text-align: right;
              width: 1489px;
              table-layout: fixed;
              margin: 40px;
              margin-top: 20px;
          }
          table.ura {
              display: table;
              table-layout: fixed;
              border-collapse: collapse;
              text-align: right;
              width: 1530px;
              height: 950px;
          }
          td {
              padding-top: 3px;
              padding-left: 5px;
              padding-right: 5px;
          }
          /* -テーブル属性 */
          div { /*外枠*/
              border: 1px solid;
              width: 1560px;
              height: 1050px;
              margin: 50px;
          }
          div.ura {
              /* display: flex; */
              justify-content: center;
              align-items: center;
              width: 1530px;
              height: 950px;
              padding-top: 50px;
              padding-bottom: 50px;
              padding-left: 15px;
              padding-right: 15px;
          }
          td.solid {
              /* 全ての線を表示 */
              border-top: 2px solid;
              border-right: 2px solid;
              border-bottom: 2px solid;
              border-left: 2px solid;
          }
          td.topBtmLftRgt {
              border-top: 2px solid;
              border-bottom: 2px solid;
              border-left: 2px solid;
              border-right: 2px solid;
          }
          td.top1BtmLftRgt {
              border-top: 1px solid;
              border-bottom: 2px solid;
              border-left: 2px solid;
              border-right: 2px solid;
          }
          td.topBtm1LftRgt {
              border-top: 2px solid;
              border-bottom: 1px solid;
              border-left: 2px solid;
              border-right: 2px solid;
          }
          td.topLftRgt {
              border-top: 2px solid;
              border-left: 2px solid;
              border-right: 2px solid;
          }
          td.btmLftRgt {
              border-bottom: 2px solid;
              border-left: 2px solid;
              border-right: 2px solid;
          }
          td.lftRgt {
              border-left: 2px solid;
              border-right: 2px solid;
          }
          td.tblTtl {
              font-size: 12px;
              text-align: center;
              vertical-align: middle;
          }
          td.shkLinTtl {
              letter-spacing: -0.6px;
          }
          td.meisaiUnit {
              font-size: xx-small;
              text-align: right;
              vertical-align: top;
          }
          td.amount {
              text-align: right;
          }
          td.outline {
              vertical-align: top;
              text-align: center;
          }
          td.allline {
              border-top: 1px solid #000000;
              border-left: 1px solid #000000;
              border-right: 1px solid #000000;
              border-bottom: 1px solid #000000;
          }
          td.linetb {
              border-top: 1px solid #000000;
              border-bottom: 1px solid #000000;
          }
          td.linetrb {
              border-top: 1px solid #000000;
              border-right: 1px solid #000000;
              border-bottom: 1px solid #000000;
          }
          td.linetlb {
              border-top: 1px solid #000000;
              border-left: 1px solid #000000;
              border-bottom: 1px solid #000000;
          }
          td.linetlr {
              border-top: 1px solid #000000;
              border-left: 1px solid #000000;
              border-right: 1px solid #000000;
          }
          td.linelrb {
              border-left: 1px solid #000000;
              border-right: 1px solid #000000;
              border-bottom: 1px solid #000000;
          }
          td.linetl {
              border-top: 1px solid #000000;
              border-left: 1px solid #000000;
          }
          td.linetr {
              border-top: 1px solid #000000;
              border-right: 1px solid #000000;
          }
          td.linerb {
              border-right: 1px solid #000000;
              border-bottom: 1px solid #000000;
          }
          td.linelb {
              border-left: 1px solid #000000;
              border-bottom: 1px solid #000000;
          }
          td.linet {
              border-top: 1px solid #000000;
          }
          td.lineb {
              border-bottom: 1px solid #000000;
          }
          td.liner {
              border-right: 1px solid #000000;
          }
          td.linel {
              border-left: 1px solid #000000;
          }
          td.linelr {
              border-left: 1px solid #000000;
              border-right: 1px solid #000000;
          }
          td.lRNoPad {
              padding-left: 0px;
              padding-right: 0px;
          }
          td.uchiwakeYmd {
              text-align: right;
              padding-right: 10px;
          }
          td.todokeshoCode {
              text-align: left;
              padding-left: 10px;
          }
          td.seiriNum {
              text-align: right;
              padding-right: 10px;
          }
          td.hyouji {
              text-align: right;
              padding-right: 10px;
          }
          td.shimei {
              text-align: left;
              padding-left: 10px;
          }
          td.monthNum {
              text-align: right;
          }
          .title {
              font-size: 11pt;
              font-weight: bold;
              text-align: center;
          }
          .normalS_C {
              font-size: 7pt;
              text-align: center;
          }
          .normalSS_C {
              font-size: 10px;
              text-align: center;
          }
          .normalSM_C {
              font-size: 7.5pt;
              text-align: center;
          }
          .normalSM_TC {
              font-size: 7.5pt;
              vertical-align: top;
              text-align: center;
          }
          .normalML_C {
              font-size: 8.5pt;
              text-align: center;
          }
          .normalL_C {
              font-size: 9pt;
              text-align: center;
          }
          .normalL_TL {
              font-size: 9pt;
              vertical-align: top;
              text-align: left;
          }
          .normalL_CL {
              font-size: 9pt;
              text-align: left;
          }
          .normalL_TR {
              font-size: 9pt;
              vertical-align: top;
              text-align: right;
          }
          .normalLL_LG {
              font-size: 12pt;
              text-align: left;
          }
          .title_left3 {
              font-size: 12pt;
              font-weight: bold;
              text-align: left;
          }
          .title_left4 {
              font-size: 8pt;
              font-weight: bold;
          }
          .spnBlnkt {
              font-size: 24pt;
              vertical-align: middle;
          }
          .titleSml {
              font-size: 16px;
          }
          .titleMid {
              font-size: 20px;
          }
          .titleBig {
              font-size: 28px;
          }
          .txtJust {
              display: flex;
              justify-content: space-between;
          }
          /* 見出し項目 */
          .oshirase {
              font-size: 7.5pt;
              line-height: 11px;
              vertical-align: top;
              text-align: left;
              word-wrap: break-word;
              overflow-wrap: break-word;
          }
          table.Rterritory {
              width: 230px;
              table-layout: fixed;
              margin: 40px;
              margin-top: 20px;
              margin-bottom: 0px;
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

  <!--半角スペース対応-->
  <xsl:template name="halfSpace">
    <xsl:param name="str"/>
    <xsl:param name="single" select="0"/>
    <xsl:choose>
      <xsl:when test="starts-with($str,' ')">
        <xsl:call-template name="halfSpace">
          <xsl:with-param name="str" select="substring-after($str,' ')"/>
          <xsl:with-param name="single" select="$single"/>
        </xsl:call-template>
      </xsl:when>
      <xsl:when test="contains($str,' ')">
        <xsl:variable name="sub" select="substring-before($str,' ')"/>
        <xsl:if test="$single &gt; 0">
          <xsl:call-template name="halfSpace">
            <xsl:with-param name="str" select="concat(substring-before($str, ' '),'&amp;nbsp;',substring-after($str,' '))"/>
            <xsl:with-param name="single" select="$single - 1"/>
          </xsl:call-template>
        </xsl:if>
        <xsl:if test="$single &lt;= 0">
          <xsl:call-template name="halfSpace">
            <xsl:with-param name="str" select="concat(substring-before($str, ' '),'&amp;nbsp;&amp;nbsp;',substring-after($str,' '))"/>
          </xsl:call-template>
        </xsl:if>
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$str" disable-output-escaping="yes" />
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

</xsl:stylesheet>

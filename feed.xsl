<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:itunes="http://www.itunes.com/dtds/podcast-1.0.dtd"
  xmlns:content="http://purl.org/rss/1.0/modules/content/"
  exclude-result-prefixes="itunes content">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/rss/channel">
<html lang="zh-CN">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title><xsl:value-of select="title"/></title>
<style>
  :root{--bg:#070a16;--panel:#0e1526;--line:rgba(255,255,255,.09);--ink:#eef2ff;--muted:#8b97b5;--accent:#2f6df6;--teal:#00c2a8}
  *{box-sizing:border-box}
  body{margin:0;background:var(--bg);color:var(--ink);line-height:1.7;
    font-family:-apple-system,BlinkMacSystemFont,"PingFang SC","Hiragino Sans GB",sans-serif}
  a{color:#7aa6ff;text-decoration:none}
  .wrap{max-width:760px;margin:0 auto;padding:56px 22px 80px}
  .kicker{font-size:11px;letter-spacing:.3em;color:#7aa6ff;font-weight:600}
  h1{font-size:38px;margin:10px 0 6px;letter-spacing:-.01em}
  .sub{color:var(--teal);font-size:15px;margin:0 0 14px}
  .desc{color:var(--muted);font-size:15px;margin:0 0 18px}
  .meta{font-size:12px;color:#5d6885;letter-spacing:.05em}
  .item{display:block;background:var(--panel);border:1px solid var(--line);
    border-radius:14px;padding:20px 22px;margin-top:14px}
  .item:hover{border-color:rgba(47,109,246,.5)}
  .item h2{font-size:19px;margin:0 0 8px;line-height:1.4}
  .item p{margin:0;color:var(--muted);font-size:14px}
  .date{font-size:12px;color:#7aa6ff;letter-spacing:.08em}
  .hint{margin-top:28px;font-size:12px;color:#5d6885}
</style>
</head>
<body><div class="wrap">
  <div class="kicker">PODCAST RSS · WEB2.5 COMPLIANCE</div>
  <h1><xsl:value-of select="title"/></h1>
  <p class="sub"><xsl:value-of select="itunes:subtitle"/></p>
  <p class="desc"><xsl:value-of select="description"/></p>
  <p class="meta">
    <xsl:value-of select="itunes:author"/> ·
    <xsl:value-of select="count(item)"/> 集 ·
    <xsl:value-of select="language"/>
  </p>
  <xsl:for-each select="item">
    <a class="item" href="{link}">
      <div class="date">
        <xsl:value-of select="substring(pubDate,6,11)"/>
        &nbsp;·&nbsp;
        <xsl:call-template name="dur"><xsl:with-param name="s" select="itunes:duration"/></xsl:call-template>
      </div>
      <h2><xsl:value-of select="title"/></h2>
      <p><xsl:value-of select="description"/></p>
    </a>
  </xsl:for-each>
  <p class="hint">这是 RSS 源的阅读视图。订阅地址就是当前浏览器地址栏中的链接，可直接粘贴到播客客户端。</p>
</div></body></html>
</xsl:template>

<xsl:template name="dur">
  <xsl:param name="s"/>
  <xsl:variable name="sec" select="number($s)"/>
  <xsl:value-of select="floor($sec div 60)"/>
  <xsl:text>:</xsl:text>
  <xsl:if test="$sec mod 60 &lt; 10">0</xsl:if>
  <xsl:value-of select="floor($sec mod 60)"/>
  <xsl:text> 分钟</xsl:text>
</xsl:template>

</xsl:stylesheet>

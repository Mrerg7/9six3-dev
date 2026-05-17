<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:atom="http://www.w3.org/2005/Atom" xmlns:dc="http://purl.org/dc/elements/1.1/"
  xmlns:itunes="http://www.itunes.com/dtds/podcast-1.0.dtd">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/rss/channel">
    <html xmlns="http://www.w3.org/1999/xhtml" lang="en">
      <head>
        <title><xsl:value-of select="title"/> — RSS Feed</title>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <style>
          :root { --bg:#09090f; --bg-2:#10101a; --border:#1e1e35; --accent:#7c3aed; --cyan:#22d3ee; --text:#e2e8f0; --muted:#6b7280; --dim:#374151; }
          * { box-sizing:border-box; margin:0; padding:0; }
          body { background:var(--bg); color:var(--text); font-family:'DM Sans',system-ui,sans-serif; font-weight:300; min-height:100vh; }
          .wrap { max-width:860px; margin:0 auto; padding:3rem 1.5rem; }
          .header { border-bottom:1px solid var(--border); padding-bottom:2rem; margin-bottom:3rem; }
          .rss-badge { font-family:monospace; font-size:0.65rem; color:var(--accent); letter-spacing:0.12em; text-transform:uppercase; margin-bottom:1rem; display:flex; align-items:center; gap:0.5rem; }
          .rss-badge::before { content:''; display:block; width:20px; height:1px; background:var(--accent); }
          h1 { font-size:2rem; font-weight:800; letter-spacing:-0.03em; margin-bottom:0.5rem; }
          .desc { color:var(--muted); font-size:0.95rem; margin-bottom:1.5rem; }
          .subscribe { font-family:monospace; font-size:0.75rem; color:var(--muted); background:var(--bg-2); border:1px solid var(--border); padding:0.6rem 1rem; display:inline-block; word-break:break-all; }
          .items { display:flex; flex-direction:column; gap:0; }
          .item { border-top:1px solid var(--border); padding:1.5rem 0; }
          .item:last-child { border-bottom:1px solid var(--border); }
          .item-title { font-size:1rem; font-weight:600; color:var(--text); margin-bottom:0.35rem; }
          .item-title a { color:inherit; text-decoration:none; }
          .item-title a:hover { color:var(--cyan); }
          .item-meta { font-family:monospace; font-size:0.7rem; color:var(--dim); margin-bottom:0.5rem; }
          .item-desc { font-size:0.875rem; color:var(--muted); line-height:1.65; }
        </style>
      </head>
      <body>
        <div class="wrap">
          <div class="header">
            <p class="rss-badge">RSS Feed</p>
            <h1><xsl:value-of select="title"/></h1>
            <p class="desc"><xsl:value-of select="description"/></p>
            <p class="subscribe">https://9six3.dev/rss.xml</p>
          </div>
          <div class="items">
            <xsl:for-each select="item">
              <div class="item">
                <div class="item-title">
                  <a><xsl:attribute name="href"><xsl:value-of select="link"/></xsl:attribute>
                    <xsl:value-of select="title"/>
                  </a>
                </div>
                <div class="item-meta"><xsl:value-of select="pubDate"/></div>
                <div class="item-desc"><xsl:value-of select="description"/></div>
              </div>
            </xsl:for-each>
          </div>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

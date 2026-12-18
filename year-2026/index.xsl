<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/year">
    <xsl:text disable-output-escaping="yes">&lt;!doctype html&gt;&#10;</xsl:text>
    <html lang="en">
      <head>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <link rel="stylesheet" href="../style.css"/>
        <link rel="icon" href="../favicon.ico" sizes="any"/>
        <link rel="icon" href="../favicon.png" type="image/png"/>
        <title>Advent of Code <xsl:value-of select="@number"/></title>
      </head>
      <body>
        <nav class="breadcrumb" aria-label="Breadcrumb">
          <a href="../">Advent of Code</a>
        </nav>
        <h1><xsl:value-of select="@number"/></h1>
        <ol>
          <xsl:for-each select="day">
            <li><a href="{@number}.html">Day <xsl:value-of select="number(@number)"/></a></li>
          </xsl:for-each>
        </ol>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

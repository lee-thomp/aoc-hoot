<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:param name="day"/>

  <xsl:template match="/year">
    <xsl:if test="not(day[@number = $day])">
      <xsl:message terminate="yes">Unknown day: <xsl:value-of select="$day"/></xsl:message>
    </xsl:if>
    <xsl:apply-templates select="day[@number = $day]"/>
  </xsl:template>

  <xsl:template match="day">
    <xsl:text disable-output-escaping="yes">&lt;!doctype html&gt;&#10;</xsl:text>
    <html lang="en">
      <head>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <link rel="stylesheet" href="../style.css"/>
        <link rel="icon" href="../favicon.ico" sizes="any"/>
        <link rel="icon" href="../favicon.png" type="image/png"/>
        <title>Advent of Code <xsl:value-of select="../@number"/>, Day <xsl:value-of select="number(@number)"/></title>
        <script defer="defer" src="../reflect.js"></script>
        <script defer="defer" src="../day.js"></script>
      </head>
      <body>
        <nav class="breadcrumb" aria-label="Breadcrumb">
          <a href="../">Advent of Code</a> / <a href="./"><xsl:value-of select="../@number"/></a>
        </nav>
        <h1>Day <xsl:value-of select="number(@number)"/></h1>
        <form id="solution-form" data-day="{@number}" data-wasm="solutions.wasm">
          <label for="puzzle-input">Puzzle input</label><br/>
          <textarea id="puzzle-input" name="puzzle-input" rows="12" cols="80"
                    autocapitalize="off" autocomplete="off" autocorrect="off"
                    spellcheck="false" required="">
          </textarea>
          <br/>
          <button type="submit">Calculate</button>
        </form>
        <p id="status" role="status" aria-live="polite"></p>
        <h2>Part 1</h2>
        <output id="part-1" for="puzzle-input">Not calculated yet</output>
        <h2>Part 2</h2>
        <output id="part-2" for="puzzle-input">Not calculated yet</output>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

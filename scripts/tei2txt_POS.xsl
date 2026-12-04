<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:cc="http://mlat.uzh.ch/2.0"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="cc tei">

  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:strip-space elements="*"/>
  <xsl:template match="text()"/>
  <xsl:template match="tei:teiHeader"/>

  <xsl:template match="cc:s">
    <xsl:value-of select="@n"/>

    <xsl:if test="cc:w[not(@lemma='@card@')]">
      <xsl:text> </xsl:text>
      <xsl:for-each select="cc:w[not(@lemma='@card@')]">
        <xsl:value-of select="@lemma"/>
        <xsl:if test="position() != last()">
          <xsl:text> </xsl:text>
        </xsl:if>
      </xsl:for-each>
      <xsl:text>.</xsl:text>
    </xsl:if>

    <xsl:text>&#10;</xsl:text>
  </xsl:template>

</xsl:stylesheet>
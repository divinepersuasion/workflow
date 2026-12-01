<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:cc="http://mlat.uzh.ch/2.0">

  <xsl:output method="xml" encoding="UTF-8" indent="no"/>

  <!-- Copie tout le document à l'identique -->
  <xsl:template match="@*|node()">
    <xsl:copy>
      <xsl:apply-templates select="@*|node()"/>
    </xsl:copy>
  </xsl:template>

  <!-- Ajoute un xml:id aux mots qui n'en ont pas -->
  <xsl:template match="cc:w[not(@xml:id)]">
    <xsl:copy>
      <xsl:attribute name="xml:id">
        <xsl:text>w</xsl:text>
        <xsl:number level="any" count="cc:w" format="000000"/>
      </xsl:attribute>
      <xsl:apply-templates select="@*|node()"/>
    </xsl:copy>
  </xsl:template>

</xsl:stylesheet>

<?xml version="1.0"?>
<xsl:stylesheet version="1.0"
 xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">
<html><body>
<h2>Liste des étudiants</h2>
<table border="1">
<tr><th>Nom</th><th>Moyenne</th></tr>
<xsl:for-each select="//etudiant">
<xsl:sort select="moyenne" order="descending"/>
<tr>
<td><xsl:value-of select="nom"/></td>
<td><xsl:value-of select="moyenne"/></td>
</tr>
</xsl:for-each>
</table>
</body></html>
</xsl:template>
</xsl:stylesheet>

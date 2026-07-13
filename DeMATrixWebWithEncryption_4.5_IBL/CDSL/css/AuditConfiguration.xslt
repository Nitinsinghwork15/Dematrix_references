<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<SCRIPT>

function SetAuditFlag(bFlag,ColId)
{
var sOnValues = document.all("hdntxtOnValues").value; 
var sOffValues = document.all("hdntxtOffValues").value; 
	if(bFlag == true)
	{
	
		sOffValues = sOffValues.replace(ColId + ',','') ;
		sOnValues = sOnValues + ColId + "," ;
	}
	else
	{
		sOnValues = sOnValues.replace(ColId + ',','') ;
		sOffValues = sOffValues + ColId + "," ;
	}
	document.all("hdntxtOnValues").value = sOnValues;
	document.all("hdntxtOffValues").value = sOffValues; 
}

function showid(sid)
{
alert(sid)
} 
</SCRIPT>
</HEAD>
<font size="1">
<TABLE border="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">
<TH> COLUMN ID </TH>
<TH> COLUMN NAME </TH>
<TH> AUDIT <br/> <INPUT id="chkSelectOn" onclick="SelectAllOn();" type="checkbox" /></TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table_Columns">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">
//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">
//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
<TD width="50"><xsl:value-of select="column_id" /> </TD>
<TD> <xsl:value-of select="Column_Name" /> </TD>
<td align="center" width="50">
<INPUT TYPE="checkbox" ID="chkStatus" Name="chkStatus" onclick="SetAuditFlag(this.checked,this.value)">
	<xsl:attribute name="VALUE">
		<xsl:value-of select="Column_Name"/>
	</xsl:attribute>
<xsl:choose>
<xsl:when test="audit_column[. = 'true' ]" >
<xsl:attribute name="checked">true</xsl:attribute>
</xsl:when>
<xsl:otherwise>
</xsl:otherwise>
</xsl:choose>
</INPUT>
</td>

</font>
</TR>
</xsl:for-each>

</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>
<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
 xmlns:ms="urn:schemas-microsoft-com:xslt" version="1.0">
<xsl:template match="/">
<HEAD>
<SCRIPT>
var RecordCount =0;
//var retVal = new Object();
var lastRowSelected = null; 
</SCRIPT>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>
<TH>BRANCH</TH>
<TH>CLIENT ID</TH>
<TH>NAME</TH>
<TH>ACTIVATION<br/>DATE</TH>
<TH>STATUS</TH>
<TH align="center"><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" />  </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/SLIPS_DETAILS_NEW_CLIENT">
<script> RecordCount = RecordCount + 1;
//alert(RecordCount);
 </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/></TD>
<TD><xsl:value-of select="BRANCH"/> </TD>
<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="CLIENT_NAME"/> </TD>
<TD><xsl:value-of select="ACTIVATION_DATE"/> </TD>
<TD><xsl:value-of select="STATUS"/> </TD>
<TD align="center"><xsl:choose>	
	<xsl:when test="STATUS_CODE[. = 'W']">
		<INPUT TYPE="checkbox" ID="chkIssueSlip" Name="chkIssueSlip" >
		<xsl:attribute name="VALUE"><xsl:value-of select="CLIENT_ID" /></xsl:attribute>
		</INPUT>
	</xsl:when>
	<xsl:otherwise>
		<xsl:value-of select="SLIP_SERIES"/> <xsl:value-of select="FROM_SLIP_NO"/> - <xsl:value-of select="TO_SLIP_NO"/> 
	</xsl:otherwise>
	</xsl:choose>
	</TD>	
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
	document.all("ResultSpan").style.display="inline";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>
  
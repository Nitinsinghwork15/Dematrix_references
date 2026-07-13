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
<TR ALIGN="CENTER" BGCOLOR="SILVER">
<TH rowspan="2">ID</TH>
<TH rowspan="2">BATCH<br/>NO</TH>
<TH rowspan="2">CLIENT<br/>ID</TH>
<TH rowspan="2">CLIENT NAME</TH>
<TH rowspan="2">INST TYPE</TH>
<TH rowspan="2">ISSUE ID</TH>
<TH colspan="3">SLIP</TH>
<TH rowspan="2">NO OF<br/>BOOKS</TH>
<!--<TH>INVENTORY MODE</TH>-->
<TH>SELECT</TH>
</TR>
<TR ALIGN="CENTER" BGCOLOR="SILVER">
<TH>SERIES</TH>
<TH>FROM NO</TH>
<TH>TO NO</TH>
<TH><INPUT id="chkAllSlip" onclick="SelectAll();" type="checkbox" /></TH>
</TR>
<TBODY>
<xsl:for-each select="NewDataSet/SLIPS_DETAILS">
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
<TD><xsl:value-of select="BATCH_NO"/> </TD>
<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="CLIENT_NAME"/> </TD>
<TD><xsl:value-of select="INST_TYPE"/> </TD>
<TD><xsl:value-of select="ISSUE_ID"/> </TD>
<TD><xsl:value-of select="SLIP_SERIES"/> </TD>
<TD><xsl:value-of select="FROM_SLIP_NO"/> </TD>
<TD><xsl:value-of select="TO_SLIP_NO"/> </TD>  
<TD><xsl:value-of select="NO_OF_BOOKS"/> </TD>  
<!--<TD><xsl:value-of select="INVENTORY_MODE"/> </TD> -->
<TD align="center">
<xsl:choose>	
	<xsl:when test="STATUS_CODE[. = 'E']">
		<INPUT TYPE="checkbox" ID="chkConfirmSlip" Name="chkConfirmSlip" >
			<xsl:attribute name="VALUE"><xsl:value-of select="BATCH_NO" />;<xsl:value-of select="ISSUE_ID"/></xsl:attribute>
		</INPUT>
	</xsl:when>
	<xsl:when test="STATUS_CODE[. = 'A']">
		<xsl:value-of select="STATUS"/>
	</xsl:when>
	<xsl:when test="STATUS_CODE[. = 'R']">
		<xsl:value-of select="STATUS"/>
	</xsl:when>	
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
	//alert('No Records found');
	document.all("ResultSpan").style.display="inline";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>
  
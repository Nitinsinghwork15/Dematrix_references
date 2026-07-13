<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script> 
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;
function setValues(PoaId, PoaName, BlockHoldings, BlockStartTime, BlockEndTime,ModBy)
{
document.all("txtPOAId").value=PoaId;
document.all("txtPOAName").value=PoaName;
if(BlockHoldings == "Y" || BlockHoldings == "y")
	document.all("chkAllowHoldings").checked = true;
else
	document.all("chkAllowHoldings").checked = false;

document.all("txtStartHrs").value=BlockStartTime.substr(0,2);
document.all("txtStartMins").value=BlockStartTime.substr(3,2);
document.all("txtEndHrs").value=BlockEndTime.substr(0,2);
document.all("txtEndMins").value=BlockEndTime.substr(3,2);




}
</script> 
<table width="100%" border="1">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH rowspan="2" width="60%">POA</TH>
<TH rowspan="2">Block Holdings</TH>
<TH colspan="2">Block Time</TH>
</TR>
<TR>
<TH>Block Start</TH>
<TH>Block End</TH>
</TR>
</THEAD>
	<xsl:for-each select="NewDataSet/Table1">
	
	<TR class="XMLgridRow">
	<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setValues(
'<xsl:value-of select="POA_ID"/>',
'<xsl:value-of select="POA_NAME"/>',
'<xsl:value-of select="BLOCK_HOLDINGS"/>',
'<xsl:value-of select="substring(BLOCK_START_TIME,12,8)"/>',
'<xsl:value-of select="substring(BLOCK_END_TIME,12,8)"/>',
'<xsl:value-of select="LAST_MODIFIED_BY"/>'
);

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

	<TD><xsl:value-of select="POA_NAME"/>(<xsl:value-of select="POA_ID"/>)</TD>
	<TD><xsl:value-of select="BLOCK_HOLDINGS"/>  </TD>
	<TD><xsl:value-of select="substring(BLOCK_START_TIME,12,8)"/>  </TD>
	<TD><xsl:value-of select="substring(BLOCK_END_TIME,12,8)"/>  </TD>
	</TR>
	
	</xsl:for-each>
</table>
</xsl:template>
</xsl:stylesheet>
  
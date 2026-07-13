<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script> 
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;
function setIssueModeSelection(mIssueFlag,InstCode)
{
ele = document.all(InstCode);
ele.checked="checked";
	if(mIssueFlag == true)
		ele.value="A";
	else
		ele.value="M";
}
function setSlipRemarkSelection(SlipRemarkFlag,InstCode)
{
ele = document.all(InstCode);
ele.checked="checked";
if(SlipRemarkFlag == true)
	ele.title="Y";
else
	ele.title="N";
}
</script> 
<font size="1">
<TABLE BORDER="1" width="100%">

<TBODY>
<tr class="XMLgridRow">
<td width="50%" valign="top">
<table width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH>DESCRIPTION</TH>
<TH>AUTO<br/> ISSUE</TH>
<TH>SLIP NO<br/>IN REMARKS</TH>
</TR>
</THEAD>
	<xsl:for-each select="NewDataSet/Table1">
	<xsl:if test="INST_CODE[. != 'GN' and . != 'GD']">
	<xsl:if test="count(/NewDataSet/Table1) div 2 &gt;= position() - 1">
	<TR class="XMLgridRow">
	<xsl:attribute name="style">cursor:hand
	</xsl:attribute>
	<xsl:attribute name="onclick">
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	this.className="XMLgridRow_selected";
	lastRowSelected = this;
	</xsl:attribute>
	<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
	<TD align="center" title="Auto Issue">
	<xsl:choose>
	<xsl:when test="SLIP_ISSUE_MODE[. = 'A']">
	<input type="checkbox"  checked="checked" >
	<xsl:attribute name="id">chkIssueMode_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="name">chkIssueMode_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="onclick">setIssueModeSelection(this.checked,'<xsl:value-of select="INST_CODE"/>')</xsl:attribute>
	</input>
	</xsl:when>
	<xsl:otherwise>
	<input type="checkbox"> 
	<xsl:attribute name="id">chkIssueMode_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="name">chkIssueMode_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="onclick">setIssueModeSelection(this.checked,'<xsl:value-of select="INST_CODE"/>')</xsl:attribute>
	</input>
	</xsl:otherwise>
	</xsl:choose>

	</TD>
	<TD align="center" title="Slip No in Remarks">
	<xsl:choose>
	<xsl:when test="SLIP_NO_IN_REMARKS[. = 'Y']">
	<input type="checkbox"  checked="checked" >
	<xsl:attribute name="id">chkRemarks_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="onclick">setSlipRemarkSelection(this.checked,'<xsl:value-of select="INST_CODE"/>')</xsl:attribute>
	</input>
	</xsl:when>
	<xsl:otherwise>
	<input type="checkbox"  >
	<xsl:attribute name="id">chkRemarks_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="onclick">setSlipRemarkSelection(this.checked,'<xsl:value-of select="INST_CODE"/>')</xsl:attribute>
	</input>
	</xsl:otherwise>
	</xsl:choose>
	<input type="checkbox" value="" name="chkConfig" style="display:none">
	<xsl:attribute name="id" ><xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="SLIP_ISSUE_MODE"/></xsl:attribute>
	<xsl:attribute name="title"><xsl:value-of select="SLIP_NO_IN_REMARKS"/></xsl:attribute>
	</input>
	</TD>
	</TR>
	</xsl:if>
	</xsl:if>
	</xsl:for-each>
</table>
</td>
<td width="50%" valign="top">
<table width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH>DESCRIPTION</TH>
<TH>AUTO<br/>ISSUE</TH>
<TH>SLIP NO<br/>IN REMARKS</TH>
</TR>
</THEAD>
	<xsl:for-each select="NewDataSet/Table1">
	<xsl:if test="count(/NewDataSet/Table1) div 2 &lt; position()-1">
	<xsl:if test="INST_CODE[. != 'GN']">
	<TR class="XMLgridRow">
	<xsl:attribute name="style">cursor:hand
	</xsl:attribute>
	<xsl:attribute name="onclick">
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	this.className="XMLgridRow_selected";
	lastRowSelected = this;
	</xsl:attribute>
	<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
	<TD align="center" title="Auto Issue">
	<xsl:choose>
	<xsl:when test="SLIP_ISSUE_MODE[. = 'A']">
	<input type="checkbox"  checked="checked" >
	<xsl:attribute name="id">chkIssueMode_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="name">chkIssueMode_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="onclick">setIssueModeSelection(this.checked,'<xsl:value-of select="INST_CODE"/>')</xsl:attribute>
	</input>
	</xsl:when>
	<xsl:otherwise>
	<input type="checkbox"> 
	<xsl:attribute name="id">chkIssueMode_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="name">chkIssueMode_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="onclick">setIssueModeSelection(this.checked,'<xsl:value-of select="INST_CODE"/>')</xsl:attribute>
	</input>
	</xsl:otherwise>
	</xsl:choose>

	</TD>
	<TD align="center" title="Slip No in Remarks">
	<xsl:choose>
	<xsl:when test="SLIP_NO_IN_REMARKS[. = 'Y']">
	<input type="checkbox"  checked="checked" >
	<xsl:attribute name="id">chkRemarks_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="onclick">setSlipRemarkSelection(this.checked,'<xsl:value-of select="INST_CODE"/>')</xsl:attribute>
	</input>
	</xsl:when>
	<xsl:otherwise>
	<input type="checkbox"  >
	<xsl:attribute name="id">chkRemarks_<xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="onclick">setSlipRemarkSelection(this.checked,'<xsl:value-of select="INST_CODE"/>')</xsl:attribute>
	</input>
	</xsl:otherwise>
	</xsl:choose>
	<input type="checkbox" value="" name="chkConfig" style="display:none">
	<xsl:attribute name="id" ><xsl:value-of select="INST_CODE"/></xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="SLIP_ISSUE_MODE"/></xsl:attribute>
	<xsl:attribute name="title"><xsl:value-of select="SLIP_NO_IN_REMARKS"/></xsl:attribute>
	</input>
	</TD>
	</TR>
	</xsl:if>
	</xsl:if>
	</xsl:for-each>
</table>
</td>
</tr>

</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>
  
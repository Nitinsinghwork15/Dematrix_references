<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RlsCount = 0 ;
var RecordCount =0;
var lastRowSelected = null; 
var CurrUserId = "";
function chkrls(ChkBox,ENTRY_BY)
{
	CurrUserId = document.all("hdnCurrentUserId").value;
	if(ENTRY_BY == CurrUserId)
	{	
		ChkBox.checked = false;
		alert('Maker Checker Can Not Be Same'); 
	}
	else
	{
		RlsCount += ChkBox.checked ? 1 : -1;
		document.all("cmdRelease").disabled = (RlsCount == 0) ? true : false;
	}
}
function setReturnValueAdhoc(RATIO_CODE,BILL_SCHEME_CODE)
{
	document.all("hdenRatioCode").value=RATIO_CODE;
	document.all("hdenSchemeCode").value=BILL_SCHEME_CODE;
}
function SetRowColour(row,RatioCode,BillSchemeCode,status)
{
	if(lastRowSelected != null)
		lastRowSelected.className = "XMLgridRow";
	row.className = "XMLgridRow_selected";
	lastRowSelected = row;
	
	setReturnValueAdhoc(RatioCode,BillSchemeCode);
	document.all("cmdNew").disabled = !(RatioCode == "" || status == '1002');
	document.all("cmdModify").disabled = !(status == '1001');
	document.all("cmdView").disabled = (RatioCode == "");
}
</script>

<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
	<TH>RATIO CODE </TH>
	<TH>SCHEME CODE </TH>
	<TH>SCHEME NAME</TH>
	<TH>START DATE</TH>
	<TH>END DATE</TH>
	<TH>ENTRY BY</TH>
	<TH>ENTRY ON</TH>
	<TH>RELEASE STATUS</TH>
</THEAD>
<TBODY>
<xsl:for-each select="BILL_SCHEMES/BILL_SCHEME">
<TR class="XMLgridRow" align="center">
<xsl:attribute name="style">cursor:hand</xsl:attribute>
<xsl:attribute name="onclick">SetRowColour(this,'<xsl:value-of select="RATIO_CODE" />','<xsl:value-of select="BILL_SCHEME_CODE" />','<xsl:value-of select="BO_STATUS" />')</xsl:attribute>

<font size="2">
<TD> <xsl:value-of select="RATIO_CODE" /> </TD>
<TD> <xsl:value-of select="BILL_SCHEME_CODE" /> </TD>
<TD> <xsl:value-of select="SCHEME_DESC" /> </TD>
<TD> <xsl:value-of select="START_DATE" /> </TD>
<TD> <xsl:value-of select="END_DATE" /> </TD>
<TD> <xsl:value-of select="ENTRY_BY" /> </TD>
<TD> <xsl:value-of select="ENTRY_ON" /> </TD>
<TD>
<xsl:choose>
<xsl:when test="BO_STATUS[. = '1001']">
<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease" >
	<xsl:attribute name="VALUE"><xsl:value-of select="RATIO_CODE" /></xsl:attribute>
	<xsl:attribute name="onclick">chkrls(this,'<xsl:value-of select="ENTRY_BY" />');</xsl:attribute>
</INPUT>
</xsl:when>
	<xsl:when test="BO_STATUS[. = '1002']">Released</xsl:when>
	<xsl:when test="BO_STATUS[. = '1003']">Cancelled</xsl:when>
</xsl:choose>

</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>
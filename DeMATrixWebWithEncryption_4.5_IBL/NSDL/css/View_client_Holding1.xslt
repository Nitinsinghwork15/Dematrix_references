<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
function setReturnValueHolding(Isin,MARKET_TYPE_CODE,SetNo,ccid,MARKET_TYPE,
							   CompanyName,ClientName)
{

document.all("txtFromDate").value=document.all("txtHoldingDate").value;
document.all("txtToDate").value=document.all("txtHoldingDate").value;
document.all("txtISINNo1").value=Isin;
document.all("txtISINShortName1").value=CompanyName;
document.all("txtClientName1").value=ClientName;
document.all("pnlDateRange").style.display="inline";

document.all("txtDisSettelmentNo").value=SetNo;

if(SetNo=="")
{
 document.all("DisMarkType").style.display="none";
}
document.all("txtDisSettelmentNo").value=SetNo;
document.all("hdnSrchMarkType").value=MARKET_TYPE_CODE;

document.all("txtSrchMarkTp").value	=MARKET_TYPE;


}
</script>
</HEAD>
<div style="OVERFLOW: auto; HEIGHT: 190px">
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER"><th><font size="2">Client Holdings</font></th>
</THEAD>
<TBODY>
<script>
document.all("txtClientId1").value='<xsl:value-of select="Holdings/CLIENT_HOLDING/CLIENT/@ID"/>'
document.all("txtClientName1").value='<xsl:value-of select="Holdings/CLIENT_HOLDING/CLIENT/CLIENT_NAME"/>';</script>
<xsl:for-each select="Holdings/CLIENT_HOLDING/CLIENT">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<TD> 
	<table border="1" width="100%" >
	<tr bgcolor="silver">
		<TH width="10%">ISIN</TH>
		<TH width="30%">Company Name</TH>
		<TH width="70%">
		<table width="100%" border="1">
		<tr>
		<th width="40%">Account Type</th>
		<th width="20%">Holding</th>
		<th width="20%">Lockin Release Date</th>
		<th width="20%">Lockin Reason</th>
		
		</tr>
		</table>
		</TH></tr>
		<xsl:for-each select="ISIN">
		<tr>
		<xsl:attribute name="onclick">
		document.all("pnlClientIsinInfo").style.display="block";
		setReturnValueHolding(
		'<xsl:value-of select="@code"/>',
		'<xsl:value-of select="ACCOUNT/MARKET_TYPE_CODE"/>',
		'<xsl:value-of select="ACCOUNT/SETTLEMENT_NO"/>',
		'<xsl:value-of select="ACCOUNT/CC_ID"/>',
		'<xsl:value-of select="ACCOUNT/MARKET_TYPE"/>',
		'<xsl:value-of select="COMPANY_NAME"/>',
		'<xsl:value-of select="../CLIENT_NAME"/>'
		);
		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow";
		this.className="XMLgridRow_selected";
		lastRowSelected = this;
	</xsl:attribute>
	<xsl:attribute name="ondblclick">
	document.all("pnlClientIsinInfo").style.display="block";
	setReturnValueHolding('<xsl:value-of select="@code"/>','<xsl:value-of select="ACCOUNT/MARKET_TYPE_CODE"/>','<xsl:value-of select="ACCOUNT/SETTLEMENT_NO"/>','<xsl:value-of select="ACCOUNT/CC_ID"/>','<xsl:value-of select="ACCOUNT/MARKET_TYPE"/>','<xsl:value-of select="COMPANY_NAME"/>','<xsl:value-of select="../CLIENT_NAME"/>');
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	this.className="XMLgridRow_selected";
	lastRowSelected = this;
	</xsl:attribute>

		<td WIDTH="10%">
		<xsl:value-of select="@code"/>
		</td>
		<td WIDTH="30%">
		<xsl:value-of select="COMPANY_NAME"/> 
		[<xsl:value-of select="ISIN_SHORT_NAME"/>]
		</td>
		
<td>
<table style="padding-top:7px; padding-bottom:8px; " border="0" width="100%" >

<!--align="center" style="padding-top:7px; padding-bottom:8px; " width="100%" bordercolor="#FF0000"  border="1" cellspacing="0" cellpadding="0"-->

<xsl:for-each select="ACCOUNT">
<tr>
<td style="border-right:1px solid #ffffff;" width="40%">
<!--<xsl:value-of select="@code"/> :-->
<xsl:value-of select="ACCT_TYPE_DESC"/><xsl:if test="string(SETTLEMENT_NO)">/</xsl:if><xsl:value-of select="SETTLEMENT_NO"/><xsl:if test="string(MARKET_TYPE)">/</xsl:if><xsl:value-of select="MARKET_TYPE"/>
</td>
<td style="border-right:1px solid #ffffff;" width="20%" align="right">
<xsl:value-of select="@Pos"/>
</td>
<td style="border-right:1px solid #ffffff;" width="20%">
<xsl:value-of select="LOCKIN_RELEASE_DATE"/>
</td>
<td width="20%">
<xsl:if test="LOCKIN_REASON_CODE[. != 0]">
<xsl:value-of select="LOCKIN_REASON_CODE"/> : 
<xsl:value-of select="LOCKIN_REASON"/>
</xsl:if>
</td>
</tr>
</xsl:for-each>
</table>
</td>

</tr>
</xsl:for-each>
	</table>
</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</div>
</xsl:template>
</xsl:stylesheet>

  
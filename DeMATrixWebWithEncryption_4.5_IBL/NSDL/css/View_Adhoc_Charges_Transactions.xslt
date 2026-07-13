<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
function setReturnValueAdhoc(ChargeType,ClientID,FirstName,Isin,
IsinName,IsinShortName,Quantity,BookingDate,ChargeDesc,MarketType,SettFee,STATUS,RECORD_ID,
StatusCode,EntryBy, EntryOn)
{

	document.all("txtClientID").value = ClientID;
	document.all("txtName").value     = FirstName;
	document.all("txtISIN").value     = Isin;
	document.all("txtISINDesc").value = IsinName.trim()+' ['+IsinShortName.trim()+']';
	document.all("hdnEntryBy").value  = EntryBy;
	if(BookingDate=="")
	BookingDate="dd/mm/yyyy";
	 
	document.all("txtQuanity").value=Quantity;
	document.all("txtBookingDate").value=BookingDate;
	document.all("txtSettNo").value=ChargeDesc;
	document.all("txtMktType").value=MarketType;
	document.all("txtsettFees").value=SettFee;
	document.all("lstChargeInfo").value = ChargeType;
	
	if(STATUS=="Y")
	{
		document.all("cmdSave").disabled=true;
		document.all("cmdUpdate").disabled=false;
		document.all("cmdDelete").disabled=false;
		document.all("hdnRecord_ID").value=RECORD_ID;
	}
	if(STATUS=="N")
	{
		document.all("cmdUpdate").disabled=true;
		document.all("cmdDelete").disabled=true;
		document.all("hdnRecord_ID").value="";
		document.all("cmdSave").disabled=true;
	}
	if(StatusCode == "1001")
	{
		document.all("cmdAuthorise").disabled=false;
	}
	else 
	{
		document.all("cmdAuthorise").disabled= true;
		document.all("cmdUpdate").disabled=true;
		document.all("cmdDelete").disabled=true;
	}

}
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" bordercolor="black">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<td>CHARGE TYPE </td>	
<td>CLIENT ID </td>
<td>CLIENT NAME </td>
<td>ISIN </td>
<td>ISIN DESCRIPTION </td>
<td>QUANTITY </td>
<td>BOOKING DATE </td>
<td>SETTLEMENT NO </td>
<td>MARKET TYPE </td>
<td>SETTLEMENT FEES </td>
<TD>ENTRY BY/ON</TD>
<td>STATUS</td>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table">
<TR class="XMLgridRow">
<xsl:attribute name="style"> cursor:hand </xsl:attribute>
<xsl:attribute name="onclick">
setReturnValueAdhoc(
'<xsl:value-of select="CHARGETYPE_CODE" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="FIRST_HOLDER_NAME" />',
'<xsl:value-of select="ISIN" />',
'<xsl:value-of select="COMPANY_NAME" />',
'<xsl:value-of select="ISIN_SHORT_NAME"/>',
'<xsl:value-of select="QUANTITY" />',
'<xsl:value-of select="BOOKING_DATE" />',
'<xsl:value-of select="SETTLEMENT_NO" />',
'<xsl:value-of select="MARKET_TYPE" />',
'<xsl:value-of select="SETTLEMENT_FEES" />',
'<xsl:value-of select="STATUS" />',
'<xsl:value-of select="RECORD_ID" />',
'<xsl:value-of select="STATUS_CODE" />',
'<xsl:value-of select="ENTRY_BY" />',
'<xsl:value-of select="ENTRY_ON" />'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<td><xsl:value-of select="CHARGETYPE_DESCRIPTION"/>  </td>
<td><xsl:value-of select="CLIENT_ID"/>  </td>
<td><xsl:value-of select="FIRST_HOLDER_NAME"/>  </td>
<td><xsl:value-of select="ISIN"/>  </td>
<td><xsl:value-of select="COMPANY_NAME"/>
<xsl:choose>
	<xsl:when test="ISIN_SHORT_NAME[. != '' ]">
		[<xsl:value-of select="ISIN_SHORT_NAME"/>]
	</xsl:when> 
</xsl:choose></td> 
<td><xsl:value-of select="QUANTITY"/>  </td>
<td><xsl:value-of select="BOOKING_DATE"/>  </td>
<td><xsl:value-of select="SETTLEMENT_NO"/>  </td>
<td><xsl:value-of select="MARKET_TYPE"/>  </td>
<td><xsl:value-of select="SETTLEMENT_FEES"/>  </td>
<TD>	
<xsl:choose>
	<xsl:when test="ENTRY_BY[. != '' ]">
		By:  <xsl:value-of select="ENTRY_BY" />
		On: <xsl:value-of select="ENTRY_ON" />
	</xsl:when>	
</xsl:choose>
</TD>
<TD>	
<xsl:choose>
	<xsl:when test="STATUS_CODE[. = 1001]">
		Captured 
	</xsl:when>
	<xsl:when test="STATUS_CODE[. = 1002]">
		Released
	<!--	Auth By:  <xsl:value-of select="AUTHORISED_BY" />
		Auth On: <xsl:value-of select="AUTHORISED_ON" /> -->
	</xsl:when>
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

  
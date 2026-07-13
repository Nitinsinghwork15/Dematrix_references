<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(EntryBy)
{	
	document.all("hdnClientId").value=EntryBy;
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH>SR NO </TH>
<TH>INSTRUCTION NO</TH>
<TH>CLIENT ID</TH>
<TH>ISIN</TH>
<TH>QUANTITY</TH>
<TH>EXEC DATE</TH>
<TH>AUTHORISE <INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" /></TH>
<TH>MARK <INPUT id="chkSelectAllMark" onclick="SelectAll();" type="checkbox" /> </TH>
<TH>UNMARK <INPUT id="chkSelectAllUnmark" onclick="SelectAll();" type="checkbox" /></TH>
<TH>NSDL WAIVER <INPUT id="chkSelectAllNSDL_WAIVER" onclick="SelectAll();" type="checkbox" /></TH>
<TH>CLIENT WAIVER <INPUT id="chkSelectAllCLIENT_WAIVER" onclick="SelectAll();" type="checkbox" /></TH>
<TH>SAME HOLDER TXN<INPUT id="chkSelectAllIsSanemHolder" onclick="SelectAll();" type="checkbox" /> </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/NON_BILLABLE_TXNS">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">

setReturnValue('<xsl:value-of select="MARKED_BY"/>');

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="TRANSACTION_NO"/> </TD>
<TD align="center"><xsl:value-of select="CLIENT_ID"/> </TD>
<TD align="center"><xsl:value-of select="ISIN"/> </TD>
<TD align="right"><xsl:value-of select="QUANTITY"/> </TD>
<TD align="center"><xsl:value-of select="BOOKING_DATE"/> </TD>


<TD align="center">
<!-- <xsl:if test="(not(<xsl:value-of select="ENTRY_BY"/> = document.all("txtName").value))" > -->
<!-- <xsl:if test="(STATUS[. = 1001])" >
	<input type="checkBox" >
	<xsl:attribute name="id">chkStatus</xsl:attribute>
	<xsl:attribute name="name">chkStatus</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="ID" /></xsl:attribute>
	</input>
</xsl:if>

<xsl:if test="(STATUS[. = 1002])" >
	Released
</xsl:if>

<xsl:if test="(STATUS[. = 1003])" >
	Cancelled
</xsl:if> -->

<xsl:if test="(STATUS[. != 1002])" >
	<xsl:if test="(MARK_STATUS[. = 'Marked'])" >
		<input type="checkBox" >
			<xsl:attribute name="id">chkAuthorise</xsl:attribute>
			<xsl:attribute name="name">chkAuthorise</xsl:attribute>
			<xsl:attribute name="value"><xsl:value-of select="TRANSACTION_TYPE" />@<xsl:value-of select="TRANSACTION_NO" /></xsl:attribute>
		</input>
	</xsl:if>
</xsl:if>	
<xsl:if test="(STATUS[. = 1002])" >
Released
</xsl:if>
</TD>
<TD align="center">
<xsl:if test="(MARK_STATUS[. != 'Marked'])" >
	<input type="checkBox" >
	  <xsl:attribute name="id">chkMark</xsl:attribute>
	  <xsl:attribute name="name">chkMark</xsl:attribute>
	  <xsl:attribute name="value"><xsl:value-of select="TRANSACTION_TYPE" />@<xsl:value-of select="TRANSACTION_NO" /></xsl:attribute>
	</input>
</xsl:if>
<xsl:if test="(MARK_STATUS[. = 'Marked'])" >
Marked
</xsl:if>

</TD>

<TD align="center">
<xsl:if test="(MARK_STATUS[. != 'Unmarked'])" >
	<input type="checkBox" >
	<xsl:attribute name="id">chkUnmark</xsl:attribute>
	<xsl:attribute name="name">chkUnmark</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="TRANSACTION_TYPE" />@<xsl:value-of select="TRANSACTION_NO" /></xsl:attribute>
	</input>
	</xsl:if>
	<xsl:if test="(MARK_STATUS[. = 'Unmarked'])" >
	Unmarked
</xsl:if>
</TD>

<TD align="center">
<xsl:if test="(NSDL_WAIVER[. != 'Y'])" >
<xsl:if test="(MARK_STATUS[. != 'Marked'])" >
	<input type="checkBox" >
	  <xsl:attribute name="id">chkNSDL_WAIVER</xsl:attribute>
	  <xsl:attribute name="name">chkNSDL_WAIVER</xsl:attribute>
	  <xsl:attribute name="value"><xsl:value-of select="TRANSACTION_TYPE" />@<xsl:value-of select="TRANSACTION_NO" /></xsl:attribute>
	</input>
</xsl:if>
<xsl:if test="(MARK_STATUS[. = 'Marked'])" >
	No
</xsl:if>
</xsl:if>
<xsl:if test="(NSDL_WAIVER[. = 'Y'])" >
Yes
</xsl:if>
</TD>


<TD align="center">
<xsl:if test="(CLIENT_WAIVER[. != 'Y'])" >
<xsl:if test="(MARK_STATUS[. != 'Marked'])" >
	<input type="checkBox" >
	  <xsl:attribute name="id">chkCLIENT_WAIVER</xsl:attribute>
	  <xsl:attribute name="name">chkCLIENT_WAIVER</xsl:attribute>
	  <xsl:attribute name="value"><xsl:value-of select="TRANSACTION_TYPE" />@<xsl:value-of select="TRANSACTION_NO" /></xsl:attribute>
	</input>
</xsl:if>
<xsl:if test="(MARK_STATUS[. = 'Marked'])" >
	No
</xsl:if>
</xsl:if>
<xsl:if test="(CLIENT_WAIVER[. = 'Y'])" >
Yes
</xsl:if>
</TD>


<TD align="center">		
				<input type="checkBox" >
				<xsl:attribute name="id">chkSameHolder</xsl:attribute>
				<xsl:attribute name="name">chkSameHolder</xsl:attribute>
				<xsl:if test="(IS_SAME_HOLDER_TXN[. = 'Y'])" >
					<xsl:attribute name="checked">true</xsl:attribute>	
				</xsl:if>	
				<xsl:if test="(STATUS[. = 1002])" >
					<xsl:attribute name="disabled"></xsl:attribute>						
				</xsl:if>			
				<xsl:attribute name="value"><xsl:value-of select="TRANSACTION_TYPE" />@<xsl:value-of select="TRANSACTION_NO" /></xsl:attribute>
				</input>		

</TD>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
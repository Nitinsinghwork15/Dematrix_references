<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<BODY>
<font size="1">
<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" class="XMLgridRow" width="100%">
<xsl:for-each select="NewDataSet/PLEDGE_DETAILS">
	<TR ><TD width="30%">SETUP DATE</TD><TD><xsl:value-of select="BUSINESS_DATE" /></TD></TR>
	<TR ><TD>SEQ NO</TD><TD><xsl:value-of select="INSTRUCTION_NO" /></TD></TR>
	<TR ><TD>PLEDGOR BO ID</TD><TD><xsl:value-of select="CLIENT_ID" /> <br/> <xsl:value-of select="FIRST_HOLDER_NAME" /> </TD></TR>
	<TR ><TD>PLEDGEE BO ID</TD><TD><xsl:value-of select="PLEDGEE_CLIENT_ID" /></TD></TR>
	<TR ><TD>ISIN</TD><TD><xsl:value-of select="ISIN" /><br/><xsl:value-of select="COMPANY_NAME" /></TD></TR>
	<TR ><TD>BALANCE TYPE</TD><TD><xsl:value-of select="BALANCE_TYPE" /></TD></TR>
	<TR >
		<TD>
			<TABLE BORDER="1" class="XMLgridRow" WIDTH="100%" >
			<TD>
			<TR><TD>PLEDGE QTY</TD></TR>
			<TR><TD>INVOKE QTY</TD></TR>
			<TR><TD>CLOSE QTY</TD></TR>
			</TD>
			</TABLE>
		</TD>
		<TD>
			<TABLE class="XMLgridRow" WIDTH="100%" >
			<TR><TD><xsl:value-of select="PLEDGE_QTY" /></TD></TR>
			<TR><TD><xsl:value-of select="CLOSED_QTY" /></TD></TR>
			<TR><TD><xsl:value-of select="INVOKED_QTY" /></TD></TR>
			</TABLE>
		</TD>
	</TR>
	<TR ><TD>EXPIRY DATE</TD><TD><xsl:value-of select="EXPIRY_DATE" /></TD></TR>
	<TR ><TD>VALUATION</TD><TD><xsl:value-of select="PLEDGE_VALUATION" /></TD></TR>
	<TR ><TD>AGREEMENT NO</TD><TD><xsl:value-of select="AGREEMENT_NO" /></TD></TR>
	<TR ><TD>PLEDGOR DP INT.REF.NO</TD><TD><xsl:value-of select="INST_ID" /></TD></TR>
	<TR ><TD>PLEDGE REMARKS</TD><TD><xsl:value-of select="REMARKS" /></TD></TR>
  <!--Name -: Nauman shaikh| 10/10/2025|CIRCULAR-margin obligation-->
  <!--<TR ><TD>Auto Pledge Flag /Cuspa/EPI/Redemption Flag</TD><TD><xsl:value-of select="AUTO_PLEDGE_FLAG_UNPAID_SECURITIES" /></TD></TR>
  <TR ><TD>Exchange ID</TD><TD><xsl:value-of select="EXCHANGE_ID" /></TD></TR>
  <TR ><TD>Other CM/BP ID/Counter CM BP ID</TD><TD><xsl:value-of select="CM_BP_ID" /></TD></TR>
  <TR ><TD>Market Type</TD><TD><xsl:value-of select="MARKET_TYPE" /></TD></TR>
  <TR ><TD>Settlement Number</TD><TD><xsl:value-of select="SETTLEMENT_NO" /></TD></TR>
  <TR ><TD>Segment ID</TD><TD><xsl:value-of select="SEGMENT_ID" /></TD></TR>
  <TR ><TD>Early Pay-in Flag</TD><TD><xsl:value-of select="BLOCK_INDICATOR" /></TD></TR>
  <TR ><TD>Client UCC</TD><TD><xsl:value-of select="Client_UCC" /></TD></TR>
  <TR ><TD>Trading Member ID</TD><TD><xsl:value-of select="TRADING_MEMBER_ID" /></TD></TR>
  <TR ><TD>Other Depository Flag for Unpaid Securities</TD><TD><xsl:value-of select="OTHER_DEPOSITORY_FLAG_FOR_UNPAID_SECURITIES" /></TD></TR>
  <TR ><TD>Other Settlement Details</TD><TD><xsl:value-of select="OTHER_SETTLEMENT_DETAILS" /></TD></TR>
  <TR ><TD>Other Depository ID</TD><TD><xsl:value-of select="OTHER_DEPOSITORY_ID" /></TD></TR>
  <TR ><TD>Other Depository Client Code</TD><TD><xsl:value-of select="OTHER_DEPOSITORY_CLIENT_CODE" /></TD></TR>-->
  <!--Name -: Nauman shaikh| 10/10/2025|CIRCULAR-margin obligation END-->

</xsl:for-each>
</TABLE>
</font>
</BODY>
</xsl:template>
</xsl:stylesheet>

  
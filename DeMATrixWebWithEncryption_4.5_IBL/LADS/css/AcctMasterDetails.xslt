<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
	var retVal = new Object();
	var lastRowSelected = null; 
	function setReturnValue()
	{
	}
</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH></TH>
<TH></TH>
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ACCOUNT_MASTER">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<TR bgcolor="#aabbcc">	<TD>LAS Account No</TD><TD><xsl:value-of select="LADS_ACCT_ID" /></TD><TD>OD Account No.</TD><TD><xsl:value-of select="OD_BANK_AC_NO" /></TD> </TR>
<TR bgcolor="#aabbcc">	<TD>LAS Account Name</TD><TD><xsl:value-of select="ACCT_NAME" /></TD><TD>First Holder Name</TD><TD><xsl:value-of select="FIRST_HOLDER_NAME" /></TD></TR>
<TR bgcolor="#aabbcc">	<TD>Client Requested OD (Rs.)</TD><TD><xsl:value-of select="OD_REQUEST" /></TD><TD>Branch Proposed Interest Rate (%)</TD><TD><xsl:value-of select="BRANCH_PROPOSED_INTEREST" /></TD></TR>
<TR bgcolor="#aabbcc">	<TD>Branch Proposed OD Limit (Rs.)</TD><TD><xsl:value-of select="BRANCH_PROPOSED_OD" /></TD><TD>HO Sanctioned Interest Rate (%)</TD><TD><xsl:value-of select="HO_SANCTIONED_INTEREST" /></TD></TR>
<TR bgcolor="#aabbcc">	<TD>HO Sanctioned OD (Rs.)</TD><TD><xsl:value-of select="HO_SANCTIONED_OD" /></TD><TD>OD Limit Date</TD><TD> <xsl:value-of select="HO_SANCTIONED_LIMIT_DATE1" /> </TD></TR>
<TR bgcolor="#aabbcc">	<TD></TD><TD></TD><TD></TD><TD></TD></TR>
<TR bgcolor="#aabbcc">	<TD>Branch Authorised DP (Rs.)</TD><TD>hard 0</TD><TD>Branch Unauthorised DP</TD><TD>hard 0</TD></TR>
<!--<TR bgcolor="#aabbcc">	<TD>HO Authorised DP (Rs.)</TD><TD>hard 0</TD><TD></TD><TD></TD></TR>-->
<TR bgcolor="#aabbcc">	<TD>DP Permitted (Rs.)</TD><TD><xsl:value-of select="CURRENT_LIMIT" /></TD><TD>Amount Drawn</TD><TD><xsl:value-of select="OUTSTANDING_AMT" /></TD></TR>
<TR bgcolor="#aabbcc">	<TD>Current Folio DP (Rs.)</TD><TD>full market valuation</TD><TD>Loan Liquidated (Rs.)</TD><TD>hard 0</TD></TR>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
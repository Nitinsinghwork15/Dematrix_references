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
<TBODY>
<xsl:for-each select="NewDataSet/ACCOUNT_MASTER">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
<!--setReturnValue('<xsl:value-of select="AC_CODE" />','<xsl:value-of select="AC_DESCRIPTION" />','<xsl:value-of select="GROUP_CODE" />','<xsl:value-of select="GROUP_DESCRIPTION" />','<xsl:value-of select="ENTRY_BY" />','<xsl:value-of select="ENTRY_ON" />','<xsl:value-of select="BALANCE" />','<xsl:value-of select="BALANCE_DATE" />');-->
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<TR bgcolor="#aabbcc">	<TD>The Current Market Value of Above Scrip(s) Rs.</TD><TD><xsl:value-of select="LADS_ACCT_ID" /></TD><TD>OD Account No.</TD><TD><xsl:value-of select="OD_Bank_Ac_no" /></TD> </TR>
<TR bgcolor="#aabbcc">	<TD>Corresponding Advance Value</TD><TD><xsl:value-of select="Acct_Name" /> </TD><TD>First Holder Name</TD><TD><xsl:value-of select="First_Holder_Name" /></TD></TR>
<TR bgcolor="#aabbcc">	<TD>Total Cumulative Advance Value</TD><TD><xsl:value-of select="Acct_Name" /> </TD><TD>Branch Proposed Interest Rate (%)</TD><TD>hard 0</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Branch Authorised</TD><TD><xsl:value-of select="Acct_Name" />< /TD><TD>HO Sanctioned Interest Rate (%)</TD><TD>hard 0</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Branch UnAuthorised<</TD><TD><xsl:value-of select="Acct_Name" /> </TD><TD>OD Limit Date</TD><TD>hard 0</TD></TR>
<TR bgcolor="#aabbcc">	<TD>HO Authorised </TD><TD></TD><TD></TD><TD></TD></TR>
<TR bgcolor="#aabbcc">	<TD>Advance Value</TD><TD><xsl:value-of select="Acct_Name" /> </TD><TD>Bank Unuthorised DP</TD><TD>hard 0</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Existing Dp</TD><TD><xsl:value-of select="Acct_Name" /> </TD><TD></TD><TD></TD></TR>
<TR bgcolor="#aabbcc">	<TD>DP Permitted (Rs.)</TD><TD><xsl:value-of select="Acct_Name" /> </TD><TD>Ammount Drawn</TD><TD>0</TD></TR>
<TR bgcolor="#aabbcc">	<TD>Total</TD><TD><xsl:value-of select="Acct_Name" /></TD> <TD>Loan Liquidated (Rs.)</TD><TD>0</TD></TR>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
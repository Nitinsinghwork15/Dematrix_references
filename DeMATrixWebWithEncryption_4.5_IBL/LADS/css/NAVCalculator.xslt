<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
</script>
</HEAD>
	<hr height="2px" color="white"/>
	<b><center>Worksheet for Calculation Of Current Drawing Power</center></b>
	<hr height="2px" color="white"/>
	
<font size="1">
	<TABLE BORDER="1" width="80%" bgcolor="#aabbcc" >
	<TBODY>
	<xsl:for-each select="NewDataSet/NAVCalc">
	<tr>
	<TD>LAS Account No.</TD>
	<TD><xsl:value-of select="LADS_ACCT_ID"/> </TD>
	<TD>Interest Rate (%)</TD>
	<TD><xsl:value-of select="Branch_Proposed_Interest"/> </TD>
	</tr>
	<tr>
	<TD>OD Bank Account No.</TD>
	<TD><xsl:value-of select="OD_Bank_Ac_no"/> </TD>
	<TD>OD Limit Date</TD>
	<TD><xsl:value-of select="HO_SANCTIONED_LIMIT_DATE"/> </TD>
	</tr>
	<tr>
	<TD>OD Requested (Rs.)</TD>
	<TD><xsl:value-of select="OD_Request"/> </TD>
	<TD> </TD>
	<TD> </TD>
	</tr>
	<tr>
	<TD>OD Limit (Rs.)</TD>
	<TD><xsl:value-of select="CURRENT_LIMIT"/> </TD>
	<TD> </TD>
	<TD> </TD>
	</tr>
	<tr>
	<TD>OD Permitted (Rs.)</TD>
	<TD><xsl:value-of select="OUTSTANDING_AMT"/> </TD>
	<TD></TD>
	<TD></TD>
	</tr>
	</xsl:for-each>
	<TR>
	</TR>
	</TBODY>
	</TABLE>
</font>
<br/>

<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> Sr No. </TH>
<TH> ISIN Details</TH>
<TH> Scrip<br/> Category</TH>
<TH> Margin (%)</TH>
<TH> Quantity </TH>
<TH> Market Rate <br/>(Rs.) <br/>
Market Date </TH>
<TH> Market Value<br/>(Rs.) </TH>
<TH> DP Valuation<br/>(Rs.) </TH>
</TR>

</THEAD>

<TBODY>
<xsl:for-each select="NewDataSet/NAVCalc1">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<TD><xsl:value-of select="Sr_No"/> </TD>
<TD><xsl:value-of select="ISIN"/><br/><xsl:value-of select="COMPANY_NAME"/> </TD>
<TD><xsl:value-of select="SCRIP_CATEGORY"/> </TD>
<TD><xsl:value-of select="MARGIN"/> </TD>
<TD><xsl:value-of select="QUANTITY"/> </TD>
<TD align="right"><xsl:value-of select="VAL_RATE"/> <br/>
<xsl:value-of select="VAL_DATE"/> </TD>
<TD align="right"><xsl:value-of select="MARKET_VALUE"/> </TD>
<TD align="right"><xsl:value-of select="CURRERNT_LIMIT"/> 
	<input type="checkBox" style="display:none">
			<xsl:attribute name="id">chkcsv</xsl:attribute>
			<xsl:attribute name="name">chkcsv</xsl:attribute>
			<xsl:attribute name="VALUE"><xsl:value-of select="ISIN"/>@<xsl:value-of select="QUANTITY"/></xsl:attribute>
			<xsl:attribute name="SPLVALUE"><xsl:value-of select="ISIN"/>@<xsl:value-of select="QUANTITY"/></xsl:attribute>
			<xsl:attribute name="checked">true</xsl:attribute>
	</input>
</TD>
</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
<br/>
<font size="1">
<TABLE BORDER="1" bgcolor="#aabbcc" width="80%">
<TBODY>
<xsl:for-each select="NewDataSet/NAVCalc2">
<tr>
<TD>The Current Market Value of the above works out to :</TD>
<TD><b><xsl:value-of select="Current_Market_value"/> </b></TD>
</tr>
<tr>
<TD>Corresponding Advance Value </TD>
<TD><b><xsl:value-of select="Advance_value"/> </b></TD>
</tr>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
<hr height="2px" color="white"/>
</font>
</xsl:template>
</xsl:stylesheet>

  
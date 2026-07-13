<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:key name="CLIENT_ID_KEY" match="STRDetails" use="CLIENT_ID"/>
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var drn="";
var User_ID="";
var RlsCount = 0 ;
var Mode = "" ;
					
</script>

</HEAD>
<BODY>
<xsl:apply-templates select="NewDataSet" mode="GROUP_CLIENT_ID"/>
</BODY>
</HTML>
</xsl:template>

<!--<xsl:template match="NewDataSet" mode="GROUP_CLIENT_ID">

<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	
	<TH>AML Trans Number</TH>   
	<TH>Date of txn.</TH>
	<TH>Target account</TH>
	<TH>ISIN company name</TH>
	<TH>Quantity</TH>
	<TH>Alert Type</TH>
	<TH>conf. By</TH>
	<TH>conf. On</TH>
	
</THEAD>

<xsl:for-each select="GROUPS[count(. | key('CLIENT_ID_KEY',CLIENT_ID)[1])=1]">										
<script> RecordCount = 0;</script>
					
<TBODY>
<xsl:for-each select="key('CLIENT_ID_KEY', CLIENT_ID)">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<font size="1">
	<TD><xsl:value-of select="AML_TRAN_NO"/></TD>
	<TD><xsl:value-of select="EXECUTION_DATE"/></TD>
	<TD><xsl:value-of select="TARGET_CLIENT_ID"/></TD>
	<TD><xsl:value-of select="ISIN"/></TD>
	<TD><xsl:value-of select="QUANTITY"/></TD>
	<TD><xsl:value-of select="ALERT_TYPE"/></TD>
	<TD><xsl:value-of select="CONFIRMED_BY"/></TD>	
	<TD><xsl:value-of select="CONFIRMED_ON"/></TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</xsl:for-each>
</TABLE>
</font>

</xsl:template>-->

<xsl:template match="NewDataSet" mode="GROUP_CLIENT_ID">
		<font size="1">
			<TABLE BORDER="1" WIDTH="100%" cellSpacing="0" cellPadding="0"> 				
				<THEAD ALIGN="CENTER" >
					<TR BGCOLOR="SILVER">	
						
						<TD><B>AML TXN NO.</B></TD>
						<TD><B>DATE OF TXN.</B></TD>
						<TD><B>TARGET ACCOUNT</B></TD>
						<TD><B>ISIN COMPANY NAME</B></TD>
						<TD><B>QUANTITY</B></TD>
						<TD><B>ALERT TYPE</B></TD>
						<TD><B>CONF. BY</B></TD>
						<TD><B>CONF. ON</B></TD>
						<TD><B>STR NO.</B></TD>
					</TR>
					</THEAD>					
					<xsl:for-each select="STRDetails[count(. | key('CLIENT_ID_KEY',CLIENT_ID)[1])=1]">										
					<script> RecordCount = 0;</script>	
					<TBODY>							
							<TR bgcolor="#aabbcc" valign="top">	
							<TD bgcolor="#aabbcc" colspan="9"><B>Client ID: </B><xsl:value-of select="CLIENT_ID"/><xsl:text>  </xsl:text><xsl:value-of select="FIRST_HOLDER_NAME"/></TD>
							<!--<TD>
							<TABLE BORDER="1" WIDTH="100%" cellSpacing="0" cellPadding="0" style="BORDER-RIGHT:#aabbcc 1px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM:STEELBLUE 1px solid">														
								-->					
							<xsl:for-each select="key('CLIENT_ID_KEY',CLIENT_ID)">
								<script> RecordCount = RecordCount + 1;</script>																
								<TR bgcolor="#aabbcc" valign="middle">
									<TD><xsl:value-of select="AML_TRAN_NO"/></TD>
									<TD><xsl:value-of select="EXECUTION_DATE"/></TD>
									<TD><xsl:value-of select="TARGET_CLIENT_ID"/></TD>
									<TD><xsl:value-of select="ISIN"/></TD>
									<TD><xsl:value-of select="QUANTITY"/></TD>
									<TD><xsl:value-of select="ALERT_TYPE"/></TD>
									<TD><xsl:value-of select="CONFIRMED_BY"/></TD>
									<TD><xsl:value-of select="CONFIRMED_ON"/></TD>
									<TD><xsl:value-of select="STR_NO"/></TD>
								</TR>			
							</xsl:for-each>				
							<!--</TABLE>
							</TD>-->	
							</TR>
						</TBODY>
				</xsl:for-each>
			</TABLE>
		</font>
	</xsl:template>

</xsl:stylesheet>

  
  
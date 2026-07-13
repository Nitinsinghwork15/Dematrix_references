<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();  
var lastRowSelected = null; 

function window_cancel()
{
	lastRowSelected = null; 
    window.returnValue = null;	
    return false;    
}
function setReturnValue()
{
}
function window_onunload() {
    if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
}
</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" WIDTH="100%">
<THEAD>
	<TH align="left" colspan="9"><b><h6>History Details For Interest Calculation Configuration</h6></b></TH>
</THEAD>
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
	<TH WIDTH="10%">Allow Interest Charging</TH>
	<TH WIDTH="7%">Rate Of Interest</TH>
	<TH WIDTH="7%">Frequency</TH>
	<TH WIDTH="7%">Grace Period</TH>
	<TH>Min. Amt For Interest Charge</TH>
	<TH>Exclude Interest On Interest</TH>
	<TH>Status</TH>
	<TH>Entry By/On</TH>
	<TH>Authorized By/On</TH>
 </THEAD>
 <TBODY>
 <xsl:for-each select="NewDataSet/INTCALCONFIG1">
	<TR class="XMLgridRow">	
		<font size="2">		
		<TD ALIGN="CENTER">
			<xsl:if test="(ALLOW_INT_CHARGING ='Y')">Yes</xsl:if> 	
			<xsl:if test="(ALLOW_INT_CHARGING ='N')">No</xsl:if> 
		</TD>
		<TD><xsl:value-of select="RATE_OF_INTEREST"/>  </TD>
		<TD><xsl:value-of select="FREQUENCY"/>  </TD>
		<TD ALIGN="CENTER"><xsl:value-of select="GRACE_PERIOD" /> </TD>
		<TD><xsl:value-of select="MIN_AMOUNT_FOR_INT_CHARGE" /> </TD>
		<TD ALIGN="CENTER">
			<xsl:if test="(EXCLUDE_INT_ON_INT ='Y')">Yes</xsl:if> 	
			<xsl:if test="(EXCLUDE_INT_ON_INT ='N')">No</xsl:if> 	
		</TD>
		<TD>
			<xsl:if test="(STATUS ='1001')">Captured</xsl:if> 
			<xsl:if test="(STATUS ='1002')">Released</xsl:if> 		
		</TD>
		<TD>By: <xsl:value-of select="ENTRY_BY" /> On: <xsl:value-of select="ENTRY_ON" /></TD>
		<TD>By: <xsl:value-of select="AUTHORIZED_BY" /> On: <xsl:value-of select="AUTHORIZED_ON" /></TD>
		</font>
	</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  
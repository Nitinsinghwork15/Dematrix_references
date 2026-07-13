<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>

var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}			

function OnOk_click()
{
retVal.Selections = Selections;
}
function window_onunload() 
{
	window.returnValue = retVal;
}


</script>
</HEAD>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH></TH>
<TH>LOAN REQUEST NO <br/>PLEDGE NO</TH>   
<TH>DP ID<br/>DP ACCT</TH>
<TH>ISIN <br/>COMPANY NAME</TH>
<TH>QUANTITY </TH>
<TH>INVOKED <br/> CLOSED</TH>
<TH>QTY <br/>TO LIQUIDATE</TH>
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/PLEDGENO">
<TR bgcolor="#aabbcc" valign="top">
<TD><input type="checkBox" >
			<xsl:attribute name="id">chkPledge<xsl:value-of select="PLEDGE_NO"/></xsl:attribute>
			<xsl:attribute name="name">chkPledge</xsl:attribute>
			<xsl:attribute name="VALUE"><xsl:value-of select="PLEDGE_NO"/></xsl:attribute>
			<xsl:attribute name="onclick">AddRemoveSelection(this.value,this.checked);</xsl:attribute>
	</input></TD>
<TD><xsl:value-of select="LOAN_REQUEST_NO"/>
	<br/><xsl:value-of select="PLEDGE_NO"/>
</TD>
<TD><xsl:value-of select="DP_ID"/><br/>
	<xsl:value-of select="CLIENT_ID"/>
</TD>
<TD><xsl:value-of select="ISIN"/> <br/> <xsl:value-of select="COMPANY_NAME"/></TD>
<TD><span id="QUANTITY"><xsl:value-of select="QUANTITY"/> </span></TD>
<TD><span id="INVOKED"><xsl:value-of select="TOTAL_INVOKED_QUANTITY"/> </span><br/><xsl:value-of select="TOTAL_CLOSED_QUANTITY"/></TD>
<TD><xsl:value-of select="TOTAL_INVOKED_QUANTITY"/>-<xsl:value-of select="TOTAL_CLOSED_QUANTITY"/></TD>

</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
<input type="button" value="   OK    " class="inputButton" onclick="OnOk_click();window_onunload();window.close()"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
 </TD>
</TR>
</TBODY>
</TABLE>
</font>
</BODY>
</xsl:template>
</xsl:stylesheet>

  
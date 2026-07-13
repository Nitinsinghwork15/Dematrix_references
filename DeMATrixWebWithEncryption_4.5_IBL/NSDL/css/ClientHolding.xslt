<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<!--
<HTML> 
<HEAD>
-->
<script>
var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}

function setReturnValue(Isin,CompanyName,IsinShortName,AcctType)
{
	if(AcctType!= "Beneficiary")
	{
		if(AcctType!= "House Balance")
		{
			if(AcctType!= "CM Pool")
			{
				if(AcctType!= "CM Delivery")
				{
					if(AcctType!= "CM Receipt")
					{
						retVal=null;
						return;
					}
				}
			}
		}
	}
	retVal = new Object();
	retVal.Isin = Isin;
	retVal.CompanyName = CompanyName;
	retVal.IsinShortName = IsinShortName;
}
function window_onunload() {
    if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
	if(retVal==null)
	{
	alert("Error, Non Beneficiary Acccount");
	return;
	}
	window_onunload();
	window.close();
}

</script>
<!--
</HEAD>
<BODY onunload="return window_onunload();">
-->
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ISIN</TH>
<TH>COMPANY</TH>
<TH>ACCT TYPE</TH>
<TH>HOLDING</TH>
<TH>PSEUDO BALANCE</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/CLIENT_HOLDING">
<TR class="XMLgridRow">

<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue("<xsl:value-of select="ISIN" />","<xsl:value-of select="COMPANY_NAME" />","<xsl:value-of select="ISIN_SHORT_NAME" />","<xsl:value-of select="DESCRIPTION" />");
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue("<xsl:value-of select="ISIN" />","<xsl:value-of select="COMPANY_NAME" />","<xsl:value-of select="ISIN_SHORT_NAME" />","<xsl:value-of select="DESCRIPTION" />");
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
Row_ondblclick();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="COMPANY_NAME"/> [<xsl:value-of select="ISIN_SHORT_NAME"/>] </TD>
<TD> <xsl:value-of select="DESCRIPTION" /> 
<xsl:if test='BENEFICIARY_TYPE_CODE = 6'>
 - <xsl:value-of select="MARKET_TYPE_DESCR" />/<xsl:value-of select="SETTLEMENT_NO" /> 
</xsl:if>
</TD>
<TD align="right"> <xsl:value-of select="ACCOUNT_POSITION" /> </TD>
<TD align="right"> <xsl:value-of select="PSEUDO_BALANCE" /> </TD>

</font>
</TR>
</xsl:for-each>
<TR>
<TD colspan="4" align="center">
<input type="button" value="   OK    " class="inputButton" accessKey="k" onclick="Row_ondblclick();"/>
<input type="button" value=" Cancel  " class="inputButton" accessKey="c" onclick="window_cancel();window.close()" />
 </TD>
</TR>


</TBODY>
</TABLE>
</font>
<!--
</BODY>
</HTML>
-->
</xsl:template>
</xsl:stylesheet>
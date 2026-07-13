<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}			
function setReturnValue(Isin,IsinShortName,CompanyCode,CompanyName,IS_PENDING_ISIN)
{
//	alert('setReturnValue');

    if(IS_PENDING_ISIN == "Y")
    {   
    retval =  window.confirm("This is the most pending  ISIN for Demat.\n Do you want to continue?")
    retVal.Isin = Isin;
	retVal.IsinShortName = IsinShortName;
	retVal.CompanyCode = CompanyCode;
	retVal.CompanyName = CompanyName;
	
	if(retval == false)
	{ 
	 return ;
	}      
    }
	retVal.Isin = Isin;
	retVal.IsinShortName = IsinShortName;
	retVal.CompanyCode = CompanyCode;
	retVal.CompanyName = CompanyName;
	
	if(IS_PENDING_ISIN == "Y")
	{
	Row_ondblclick();
	window.close();
	}
	
}
function window_onunload() {

//alert(retVal.Isin+"\n" +retVal.IsinShortName+"\n" +retVal.CompanyCode+"\n" +retVal.CompanyName); 
    if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
	window_onunload();
}


</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> ISIN</TH>
<TH width="150"> COMPANY NAME </TH>
<TH width="200"> ISIN SHORT NAME </TH>
<TH width="50"> COMPANY CODE </TH>
<TH width="50"> PENDING ISIN </TH>
<TH width="100"> ISIN STATUS </TH>
<TH width="100"> SECURITY TYPE </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ISIN_MASTER">
<TR class="XMLgridRow">
	<xsl:attribute name="onmouseover">//this.bgColor="red";
	</xsl:attribute>
	<xsl:attribute name="onmouseout">//this.bgColor="#999900";
	</xsl:attribute>
	<xsl:attribute name="style">cursor:hand
	</xsl:attribute>
	<xsl:attribute name="onclick">
	setReturnValue(
	"<xsl:value-of select="ISIN" />",
	"<xsl:value-of select="ISIN_SHORT_NAME" />",
	"<xsl:value-of select="COMAPANY_CODE" />",
	"<xsl:value-of select="COMPANY_NAME" />",
	"<xsl:value-of select="IS_PENDING_ISIN" />");
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	this.className="XMLgridRow_selected";
	lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
"<xsl:value-of select="ISIN" />",
"<xsl:value-of select="ISIN_SHORT_NAME" />",
"<xsl:value-of select="COMAPANY_CODE" />",
"<xsl:value-of select="COMPANY_NAME" />",
"<xsl:value-of select="IS_PENDING_ISIN" />");
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD> <xsl:value-of select="COMPANY_NAME" /> </TD>
<TD><xsl:value-of select="ISIN_SHORT_NAME" /> </TD>
<TD><xsl:value-of select="COMPANY_CODE" /> </TD>
<TD><xsl:value-of select="IS_PENDING_ISIN" /> </TD>
<TD><xsl:value-of select="ISIN_STATUS" /> </TD>
<TD><xsl:value-of select="SECURITY_TYPE" /> </TD>
</font>
</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
<input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
 </TD>
</TR>

</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
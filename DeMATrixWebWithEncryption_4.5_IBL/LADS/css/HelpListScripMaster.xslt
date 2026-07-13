<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
	var retVal = new Object();
	var lastRowSelected = null; 
	function setReturnValue(ISIN,COMPANY_NAME,SCRIP_CATEGORY,BSECODE)
	{
		retVal.ISIN =ISIN ;
		retVal.COMPANY_NAME=COMPANY_NAME;
		retVal.SCRIP_CATEGORY= SCRIP_CATEGORY;
		retVal.BSECODE =BSECODE;
	}

function window_cancel() 
{
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
} 

function window_onunload() 
{
    if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
	window_onunload()
}
	
</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> ISIN</TH>
<TH> COMPANY NAME </TH>
<TH> SCRIP CATEGORY</TH>
<TH> BSE CODE</TH>
<TH> CURRENT LIMIT</TH>
<TH> STATUS</TH>
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/VIEW_SCRIP_DETAILS">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="ISIN" />','<xsl:value-of select="COMPANY_NAME" />','<xsl:value-of select="SCRIP_CATEGORY" />','<xsl:value-of select="BSECODE" />');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="ISIN" />','<xsl:value-of select="COMPANY_NAME" />','<xsl:value-of select="SCRIP_CATEGORY" />','<xsl:value-of select="BSECODE" />');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
window.close();
</xsl:attribute>
<TD><xsl:value-of select="ISIN"/> </TD>
<TD><xsl:value-of select="COMPANY_NAME"/> </TD>
<TD><xsl:value-of select="SCRIP_CATEGORY"/> </TD>
<TD><xsl:value-of select="BSECODE"/> </TD>
<TD><xsl:value-of select="CURRENT_EXPOSURE"/> </TD>
<TD><xsl:value-of select="BO_STATUS_DESC"/> </TD>
</TR>
</xsl:for-each>
<TR>
<TD colspan="11" align="center">
<input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" />
 </TD>
</TR>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</BODY>
</xsl:template>
</xsl:stylesheet>

  
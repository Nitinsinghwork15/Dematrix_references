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
    window.returnValue =  null;	 
    return false;    
} 
function setValue(code,desc) 
{ 	
	//alert("Code ["+code+"]  Description ["+desc+"]" );	
	document.all("txtInstRejReasonCode").value = code;
	document.all("txtInstRejReasonDesc").value = desc;
	document.all("lstRejReasonInst").value = document.all("lstInstructionCode").value ;
}
function window_onunload() {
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

<TABLE BORDER="1" WIDTH="100%"> 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>CODE </TH>
<TH>DESCRIPTION</TH>
</THEAD>
<TBODY>                    
<xsl:for-each select="NewDataSet/INST_REJ_REASONS">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onclick">	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow" ;
	setValue("<xsl:value-of select="REJ_REASON_CODE" />","<xsl:value-of select="DESCRIPTION" />");	
	this.className="XMLgridRow_selected";
	lastRowSelected = this; 	
</xsl:attribute>
<!--INST_CODE
REJ_REJ_REASON_CODE
DESCRIPTION -->
<xsl:attribute name="ondblclick">	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow" ;
	setValue("<xsl:value-of select="REJ_REASON_CODE" />","<xsl:value-of select="DESCRIPTION" />");			
	this.className="XMLgridRow_selected";
	lastRowSelected = this; 
</xsl:attribute>
<font size="2">

<TD><xsl:value-of select="REJ_REASON_CODE" /></TD>
<TD><xsl:value-of select="DESCRIPTION" /></TD>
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
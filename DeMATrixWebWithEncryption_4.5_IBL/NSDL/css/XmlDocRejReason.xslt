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

	//alert("Code ["+code+"]  REASON_DESC ["+desc+"]" );	
	document.all("txtRejReasonCode").value = code;

	document.all("txtRejReasonDesc").value = desc;

	document.all("lstDocumentType").value = document.all("lstSearchDocumentType").value ;
	document.all("cmdUpdate").disabled=false;
	document.all("cmdSave").disabled=true;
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
<TH>REASON_DESC</TH>
</THEAD>
<TBODY>                    
<xsl:for-each select="NewDataSet/DOC_REJ_REASONS">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onclick">	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	setValue("<xsl:value-of select="REASON_CODE" />","<xsl:value-of select="REASON_DESC" />");	
	this.className="XMLgridRow_selected";
	lastRowSelected = this; 	
</xsl:attribute>
<!--INST_CODE
REJ_REASON_CODE
REASON_DESC -->
<xsl:attribute name="ondblclick">	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	setValue("<xsl:value-of select="REASON_CODE" />","<xsl:value-of select="REASON_DESC" />");			
	this.className="XMLgridRow_selected";
	lastRowSelected = this; 
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="REASON_CODE" /></TD>
<TD><xsl:value-of select="REASON_DESC" /></TD>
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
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
function setValue(code,desc,CLIENT_TYPE,ACCT_TYPE,ACCT_SUB_TYPE,Mandatory)
{ 	
	//alert("Code ["+code+"]  Description ["+desc+"]" );
	
	
		
	document.all("txtDocReqCode").value = code;
	document.all("txtDocReqDesc").value = desc;
	if(Mandatory=="Y")
		document.all("chkMandatory").checked=true;
	if(Mandatory=="N")
		document.all("chkMandatory").checked=false;
	
	
	document.all("lstDocReqAccntType").value=CLIENT_TYPE;
	populatelstSaveAccntType();
	document.all("lstSaveAccntType").value  =ACCT_TYPE;
	lstSaveAccntType_onchange();
	
	document.all("lstSaveAcctSubType").value=ACCT_SUB_TYPE;
	
	/*document.all("lstDocReqAccntType").value = document.all("lstDocReqSearchAcctType").value ;
	document.all("lstSaveAccntType").value = document.all("lstAccntType").value ;
	*/
	
	
	
	
	/*document.all("lstSaveAcctSubType").value = document.all("lstAcctSubType").value ;
*/
	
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
<TH>ACCT TYPE</TH>
<TH>ACCT SUB TYPE</TH>
</THEAD>
<TBODY>                    
<xsl:for-each select="NewDataSet/ACCTOPENDOCS_MASTER">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onclick">	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	setValue(
	"<xsl:value-of select="DOC_CODE" />",
	"<xsl:value-of select="DOC_DESCRIPTION" />",
	"<xsl:value-of select="CLIENT_TYPE" />",
	"<xsl:value-of select="ACCT_TYPE" />",
	"<xsl:value-of select="ACCT_SUB_TYPE" />",
	"<xsl:value-of select="Mandatory" />"
	);	
	this.className="XMLgridRow_selected";
	lastRowSelected = this; 	
</xsl:attribute>
<xsl:attribute name="ondblclick">	
	if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow";
	setValue(
	"<xsl:value-of select="DOC_CODE" />",
	"<xsl:value-of select="DOC_DESCRIPTION" />",
	"<xsl:value-of select="CLIENT_TYPE" />",
	"<xsl:value-of select="ACCT_TYPE" />",
	"<xsl:value-of select="ACCT_SUB_TYPE" />",
	"<xsl:value-of select="Mandatory" />"
	);			
	this.className="XMLgridRow_selected";
	lastRowSelected = this; 
</xsl:attribute>
<font size="2">
<!--ACCOUNT_TYPE-->

<TD><xsl:value-of select="DOC_CODE" /></TD>
<TD><xsl:value-of select="DOC_DESCRIPTION" /></TD>
<TD><xsl:value-of select="ACCT_TYPE_DESC" /></TD>
<TD><xsl:value-of select="ACCT_SUB_TYPE_DESC" /></TD>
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

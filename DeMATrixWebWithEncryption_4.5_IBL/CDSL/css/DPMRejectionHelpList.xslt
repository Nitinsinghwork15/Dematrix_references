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
function setReturnValue(REJECTION_REASON_TYPE, REJECTION_REASON_SUBTYPE ,DESCRIPTION)
{	
retVal.REJECTION_REASON_TYPE = REJECTION_REASON_TYPE;
retVal.REJECTION_REASON_SUBTYPE = REJECTION_REASON_SUBTYPE;
retVal.DESCRIPTION =	DESCRIPTION;
}
function window_onunload() {
//alert(retVal.BankCode+"\n" +retVal.BankName+"\n" +retVal.BranchCode+"\n" +retVal.BranchName+"\n" +retVal.MICR); 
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


<BODY onunload="return window_onunload()" >
<font size="1">
<TABLE BORDER="1" WIDTH="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">      
<TR>
<TH ROWSPAN="2">INSTRUCTION TYPE</TH>
<TH ROWSPAN="2">SUB TYPE CODE</TH>
<TH COLSPAN="2">DESCRIPTION</TH>
</TR>
</THEAD>
<TBODY>   
<xsl:for-each select="NewDataSet/INST_PLEDGE_MASTER">
<!--<xsl:if test='not(string-length(CLIENT_ID)=0)'> -->
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
 
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="REJECTION_REASON_TYPE" />',
'<xsl:value-of select="REJECTION_REASON_SUBTYPE" />',
'<xsl:value-of select="DESCRIPTION" />');

		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow" ;
			objModifyButton = getElementById('cmdModify')
		if (objModifyButton!=null)
			objModifyButton.disabled = false ;
		this.className="XMLgridRow_selected";
		lastRowSelected = this; 
</xsl:attribute>

<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="REJECTION_REASON_TYPE" />',
'<xsl:value-of select="REJECTION_REASON_SUBTYPE" />',
'<xsl:value-of select="DESCRIPTION" />');

		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow" ;
		objModifyButton = getElementById('cmdModify')
		if (objModifyButton!=null)
			objModifyButton.disabled = false ;
		this.className="XMLgridRow_selected";
		lastRowSelected = this;
		window.close();
</xsl:attribute>


<font size="1">
<TD><xsl:value-of select="REJECTION_REASON_TYPE" /></TD>
<TD><xsl:value-of select="REJECTION_REASON_SUBTYPE" /></TD>
<TD><xsl:value-of select="DESCRIPTION" /></TD>
<!-- --> 
</font>
</TR>
<!--</xsl:if> -->
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;     
}

function setReturnValue(opid,name, linePerPage,colsPerPage,
			topMargin,leftMargin,printdStnry)
		{
	document.all("hdnSelectedItem").value =opid;
	document.all("txtRptName").value = name;
	document.all("txtLinesPerPage").value = linePerPage;
	document.all("txtColPerLine").value =colsPerPage;
	document.all("txtLeftMargin").value =leftMargin ;
	document.all("txtTopMargin").value =topMargin ;	
	if (printdStnry == "Y")
	{		
		document.all("chkPrePrinted2").checked  = "true" ;				
	}
	if(printdStnry == "N")
	{		
		document.all("chkPrePrinted2").checked = "false";		
	}
	alert(document.all("chkPrePrinted2").checked);	
		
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

<font size="1">
<TABLE border="1" width="95%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">
<TH>NAME </TH>
<TH>DP CODE</TH>

 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/REPORT_MASTER">
<TR bgcolor="#aabbcc">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="OP_ID" />',     
'<xsl:value-of select="NAME" />',   
'<xsl:value-of select="LINES_PER_PAGE" />', 
'<xsl:value-of select="COLS_PER_LINE" />',
'<xsl:value-of select="TOP_MARGIN" />', 
'<xsl:value-of select="LEFT_MARGIN" />', 
'<xsl:value-of select="PRINTED_STATIONARY" />');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="OP_ID" />',   
'<xsl:value-of select="NAME" />',   
'<xsl:value-of select="LINES_PER_PAGE" />', 
'<xsl:value-of select="COLS_PER_LINE" />',
'<xsl:value-of select="TOP_MARGIN" />', 
'<xsl:value-of select="LEFT_MARGIN" />', 
'<xsl:value-of select="PRINTED_STATIONARY"/>');

if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="NAME" /></TD>
<TD><xsl:value-of select="DP_CODE"/></TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
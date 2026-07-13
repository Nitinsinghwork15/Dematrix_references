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
function setReturnValue(FromDate,ToDate)
{
	retVal.FromDate = FromDate ;
	retVal.ToDate  = ToDate;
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
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
	<TH>Bill Type</TH>
	<TH colspan="2"><xsl:value-of select="NewDataSet/BillPeriodDetails/BILL_TYPE"/></TH>
</TR>
<TR>
<TH> From Date</TH>
<TH> To Date</TH>
<TH> Bill Generation Date</TH>
</TR>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BillPeriodDetails">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="FROM_DATE" />','<xsl:value-of select="TO_DATE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="FROM_DATE" />','<xsl:value-of select="TO_DATE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="FROM_DATE"/>  </TD>
<TD><xsl:value-of select="TO_DATE"/>  </TD>
<TD><xsl:value-of select="BILL_DATE" /> </TD>
</font>
</TR>
</xsl:for-each>

<TR>
<TD colspan="4" align="center">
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

  
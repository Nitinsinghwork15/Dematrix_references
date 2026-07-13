<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var retVal = new Object();

var lastRowSelected = null; 
function setReturnValue(SlipNoFormatId)
{
//	alert('setReturnValue');
	retVal.SlipNoFormatId = SlipNoFormatId;
	alert(retVal.SlipNoFormatId);
}
function window_onunload() {
alert(retVal.SlipNoFormatId); 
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


<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> SLIP NO FORMAT ID </TH>
<TH> INST CODE</TH>
<TH> SERIES PART LEN </TH>
<TH> TOTAL LEN </TH>
<TH> CREATED BY </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/slip_no_format">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="SLIP_NO_FORMAT_ID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="SLIP_NO_FORMAT_ID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="SLIP_NO_FORMAT_ID"/>  </TD>
<TD><xsl:value-of select="INST_CODE"/>  </TD>
<TD><xsl:value-of select="SERIES_PART_LEN" /> </TD>
<TD> <xsl:value-of select="TOTAL_LEN" /> </TD>
<TD> <xsl:value-of select="CREATED_BY" /> </TD>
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

  
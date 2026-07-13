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
function setReturnValue(SlipNoFormatId,SeriesPartLen,TotalLen)
{

	retVal.SlipNoFormatId = SlipNoFormatId ;
	retVal.SeriesPartLen = SeriesPartLen  ;
	retVal.TotalLen= TotalLen ;	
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
<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH rowspan="2"> SLIP NO FORMAT ID </TH>
<TH rowspan="2"> INST CODE</TH>
<TH colspan="3">PART LENGTH</TH>
<TH rowspan="2"> CREATED BY </TH>
</TR>
<TR>
<TH> SERIES </TH>
<TH> NUMBER </TH>
<TH> TOTAL LEN </TH>
</TR>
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
setReturnValue('<xsl:value-of select="SLIP_NO_FORMAT_ID" />','<xsl:value-of select="SERIES_PART_LEN" />','<xsl:value-of select="TOTAL_LEN" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="SLIP_NO_FORMAT_ID" />','<xsl:value-of select="SERIES_PART_LEN" />','<xsl:value-of select="TOTAL_LEN" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="SLIP_NO_FORMAT_ID"/>  </TD>
<TD><xsl:value-of select="INST_CODE"/>  </TD>
<TD><xsl:value-of select="SERIES_PART_LEN" /> </TD>
<TD><xsl:value-of select="NUMBER_LEN" /></TD>
<TD> <xsl:value-of select="TOTAL_LEN" /> </TD>
<TD> <xsl:value-of select="CREATED_BY" /> </TD>
</font>
</TR>
</xsl:for-each>
<TR>
<TD colspan="2" align="center">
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

  
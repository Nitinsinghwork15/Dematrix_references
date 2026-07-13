<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}			
function setReturnValue(CourierCode,CourierName)
{
	retVal.CourierCode = CourierCode;
	retVal.CourierName = CourierName;
	
}
function window_onunload() {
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
<font size="2" color="blue"><b><u>Courier Details</u></b> </font>
<br/>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> COURIER CODE </TH>
<TH> NAME </TH>
<TH> ADDRESS </TH>
<TH> PHONE </TH>
<TH> FAX </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/COURIER_MASTER">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="COURIER_CODE" />','<xsl:value-of select="NAME" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="COURIER_CODE" />','<xsl:value-of select="NAME" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
Row_ondblclick();
window.close();
</xsl:attribute>

<TD><xsl:value-of select="COURIER_CODE"/> </TD>
<TD><xsl:value-of select="NAME"/> </TD>
<TD><xsl:value-of select="ADDRESS_1"/> <br/>
<xsl:value-of select="ADDRESS_2"/> <br/>
<xsl:value-of select="ADDRESS_3"/> </TD>
<TD><xsl:value-of select="PHONE"/> </TD>
<TD><xsl:value-of select="FAX"/> </TD>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
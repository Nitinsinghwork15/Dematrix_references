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

function setReturnValue(RegistrarCode,RegistrarName)
{
//	alert('setReturnValue');
	retVal.RegistrarCode = RegistrarCode;
	retVal.RegistrarName = RegistrarName;	
	//alert(retVal.RegistrarCode+"\n" +retVal.RegistrarName+"\n" +retVal.RegistrarCode+"\n" +retVal.RegistrarName+"\n" +retVal.MICR);
}
function window_onunload() {
//alert(retVal.RegistrarCode+"\n" +retVal.RegistrarName+"\n" +retVal.RegistrarCode+"\n" +retVal.RegistrarName+"\n" +retVal.MICR); 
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
<TH> ID </TH>
<TH> ISIN</TH>
<TH> COMPANY NAME </TH>
<TH> REGISTRAR CODE</TH>
<TH> REGISTRAR NAME</TH>
<TH> PIN CODE</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/REGISTRAR_MASTER">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="CODE" />',
'<xsl:value-of select="REGISTRAR" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="CODE" />','<xsl:value-of select="REGISTRAR" />');
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD> <xsl:value-of select="COMPANY_NAME" /> </TD>
<TD><xsl:value-of select="CODE" /> </TD>
<TD> <xsl:value-of select="REGISTRAR" /> </TD>
<TD> <xsl:value-of select="REGISTRAR_ADDRESS3" /> </TD>
</font>
</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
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

  
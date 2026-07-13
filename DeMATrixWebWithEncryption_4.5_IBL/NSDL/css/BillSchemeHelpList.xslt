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

function setReturnValue(SchemeCode,SchemeDesc)
{
//	alert('setReturnValue');
	retVal.SchemeCode = SchemeCode;
	retVal.SchemeDesc = SchemeDesc;	
	//alert(retVal.SchemeCode+"\n" +retVal.SchemeDesc+"\n" +retVal.SchemeCode+"\n" +retVal.SchemeDesc+"\n" +retVal.MICR);
}
function window_onunload() {
//alert(retVal.SchemeCode+"\n" +retVal.SchemeDesc+"\n" +retVal.SchemeCode+"\n" +retVal.SchemeDesc+"\n" +retVal.MICR); 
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
<BODY onunload="return window_onunload();" >
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> NO. </TH>
<TH> SCHEME CODE </TH>
<TH> SCHEME </TH>
<TH>START DATE</TH>
<TH>END DATE</TH>
<TH>STATUS</TH>
<!--TH>SCHEME TYPE</TH>
<TH>SCHEME CHANGE</TH-->
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BILL_SCHEMES">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="BILL_SCHEME_CODE" />',
'<xsl:value-of select="SCHEME_DESC" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="BILL_SCHEME_CODE" />','<xsl:value-of select="SCHEME_DESC" />');
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID" /> </TD>
<TD><xsl:value-of select="BILL_SCHEME_CODE" /> </TD>
<TD> <xsl:value-of select="SCHEME_DESC" /> </TD>
<TD> <xsl:value-of select="START_DATE" /> </TD>
<TD> <xsl:value-of select="END_DATE" /> </TD>
<td>
	<xsl:if test="(BO_STATUS ='1001')">
			Captured
	</xsl:if>

	<xsl:if test="(BO_STATUS ='1002')"> 
			Released
	</xsl:if>
	<xsl:if test="(BO_STATUS ='9999')"> 
			Released
	</xsl:if>
</td>


<!--TD> <xsl:value-of select="SCHEME_TYPE" /> </TD>
<TD>
<xsl:choose>
<xsl:when test="SCHEME_CHANGE[. = 'M']">
Manual
</xsl:when>
<xsl:otherwise>
Auto
</xsl:otherwise>
</xsl:choose>
</TD-->
</font>
</TR>
</xsl:for-each>
<TR>
<TD colspan="6" align="center">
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

  
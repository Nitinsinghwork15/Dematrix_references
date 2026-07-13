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

function setReturnValue(CMBPId,CMName,CCId,DPId,DPName,CCName,CCCMId)
{
	retVal.CMBPId = CMBPId;
	retVal.CMName = CMName;
	retVal.CCId = CCId;
	retVal.DPId = DPId;
	retVal.DPName=DPName;
	retVal.CCName=CCName;
	retVal.CCCMId = CCCMId;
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
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
  

<TH> ID </TH>
<TH> CM BP ID</TH>
<TH> CM Name </TH>
<TH> DP ID </TH>

 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/CMBP_DETAILS">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="BP_ID" />','<xsl:value-of select="BP_NAME" />','<xsl:value-of select="CC_ID" />','<xsl:value-of select="DP_ID" />','<xsl:value-of select="DP_NAME" />','<xsl:value-of select="CC_NAME" />','<xsl:value-of select="CC_CM_ID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">

setReturnValue('<xsl:value-of select="BP_ID" />','<xsl:value-of select="BP_NAME" />','<xsl:value-of select="CC_ID" />','<xsl:value-of select="DP_ID" />','<xsl:value-of select="DP_NAME" />','<xsl:value-of select="CC_NAME" />','<xsl:value-of select="CC_CM_ID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="BP_ID"/>  </TD>
<TD><xsl:value-of select="BP_NAME" /> </TD>
<TD> <xsl:value-of select="DP_ID" /> </TD>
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

  
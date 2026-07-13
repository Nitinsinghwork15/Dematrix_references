<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var retVal = new Object();
var lastRowSelected = null;  

function setReturnValue(GroupId ,Description)
{
	retVal.GroupId = GroupId;			
	retVal.GroupName  = Description ;
	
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
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" WIDTH="90%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">


<TH> GROUP ID </TH>
<TH> DESCRIPTION </TH> 
 </THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/RESPONSE">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="ID" />','<xsl:value-of select="DESCRIPTION" />','<xsl:value-of select="SHORT_NAME" />','<xsl:value-of select="FIRST_HOLDER_NAME" />','<xsl:value-of select="BENEFICIARY_CATEGORY_CODE" />','<xsl:value-of select="BPID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">

setReturnValue('<xsl:value-of select="ID" />','<xsl:value-of select="DESCRIPTION" />','<xsl:value-of select="SHORT_NAME" />','<xsl:value-of select="FIRST_HOLDER_NAME" />','<xsl:value-of select="BENEFICIARY_CATEGORY_CODE" />','<xsl:value-of select="BPID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION" /> </TD>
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

  
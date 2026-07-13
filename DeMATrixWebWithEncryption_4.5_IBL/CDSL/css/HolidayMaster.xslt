<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<!--<HTML> 
<HEAD>
-->
<script> 



function window_onclick() 
{

    if(lastRowSelected != null)
		window.returnValue = retVal;
	
	else window.returnValue = null;	
    return true;    
}


function Row_ondblclick()
{
	window_onclick();
}


</script>
<!--</HEAD>

<BODY onclick="return window_onclick();">
-->
<font size="1">
<TABLE  border="1" width="100%" cellspacing="0" cellpadding="0" style="border-style:solid; border-collapse:collapse; border-width:1px;">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">

<TH> DATE_OF_HOLIDAY </TH>
<TH> HOLIDAY_FOR </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/HOLIDAY_MASTER">
<script> RecordCount = RecordCount + 1; </script>

<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";</xsl:attribute>
<xsl:attribute name="style">cursor:hand</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="DATE_OF_HOLIDAY" />','<xsl:value-of select="HOLIDAY_FOR" />','<xsl:value-of select="ENTRY_BY" />','<xsl:value-of select="LAST_MODIFIED_ON" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;


this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
 <font size="2">
<TD><xsl:value-of select="DATE_OF_HOLIDAY"/>  </TD>
<TD><xsl:value-of select="HOLIDAY_FOR"/>  </TD>


</font>
</TR>
</xsl:for-each>

</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
document.all("cmdModify").style.display="block";
}



</script>
</font>
<!--
</BODY>
</HTML>
-->
</xsl:template>
</xsl:stylesheet>

  
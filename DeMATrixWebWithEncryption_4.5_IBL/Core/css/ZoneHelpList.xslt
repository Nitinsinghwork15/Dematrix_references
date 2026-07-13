<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
	var retVal = new Object();

	var lastRowSelected = null;  

	function setReturnValue(ZoneId ,ZoneName)
	{
		retVal.ZoneId = ZoneId;			
		retVal.ZoneName  = ZoneName ;
		
	}
	function window_cancel() {
		lastRowSelected = null;
		window.returnValue = null;	
		return false;    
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
	<TH>Zone Code</TH>
	<TH>Zone Name</TH>
</THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/ZONE_MASTER">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="ZONE_ID" />','<xsl:value-of select="ZONE_NAME" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">

setReturnValue('<xsl:value-of select="ZONE_ID" />','<xsl:value-of select="ZONE_NAME" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ZONE_ID"/>  </TD>
<TD><xsl:value-of select="ZONE_NAME" /> </TD>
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

  
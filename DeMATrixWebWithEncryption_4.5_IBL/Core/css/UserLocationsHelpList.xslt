<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet" />
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}

function setReturnValue(LocationId,LocationName)
{
	retVal.LocationId = LocationId ;
	retVal.LocationName = LocationName ;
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
<TABLE BGCOLOR="ButtonFace" border="1" cellpadding="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> LOCATION ID </TH>
<TH> NAME</TH>
<TH> CITY </TH>
<TH> STATE</TH>
<TH> PINCODE</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/USER_LOCATIONS">
<TR bgcolor="#aabbcc">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="LOCATION_ID"/>','<xsl:value-of select="NAME"/>');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="LOCATION_ID"/>','<xsl:value-of select="NAME"/>');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="LOCATION_ID"/>  </TD>
<TD><xsl:value-of select="NAME"/>  </TD>
<TD><xsl:value-of select="CITY" /> </TD>
<TD> <xsl:value-of select="STATE" /> </TD>
<TD> <xsl:value-of select="PINCODE" /> </TD>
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

  
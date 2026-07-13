<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
  var retVal = new Object();
  var lastRowSelected = null;

  function setReturnValue(LOCKIN_ID,LOCKIN_REASON_CODE,LOCKIN_EXPIRY_DATE)
  {
  retVal.LOCKIN_ID = LOCKIN_ID;
  retVal.LOCKIN_REASON_CODE=LOCKIN_REASON_CODE;
  retVal.LOCKIN_EXPIRY_DATE=LOCKIN_EXPIRY_DATE;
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
  window_onunload()
  }
</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH>Sr No</TH>
<TH>ISIN</TH>
<TH>ISIN SHORT NAME</TH>
<TH>Lockin Id</TH>
<TH>Available Quantity</TH>
<TH>Lockin Reason Code</TH>
<TH>Description</TH>
<TH>Lockin Expiry Date</TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/LockinIdDetails">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="LOCKIN_ID" />','<xsl:value-of select="LOCKIN_REASON_CODE" />','<xsl:value-of select="LOCKIN_EXPIRY_DATE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="LOCKIN_ID" />','<xsl:value-of select="LOCKIN_REASON_CODE" />','<xsl:value-of select="LOCKIN_EXPIRY_DATE" />');
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>
<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="ISIN_SHORT_NAME"/>  </TD>
<TD><xsl:value-of select="LOCKIN_ID" /> </TD>
<TD><xsl:value-of select="AVAILABLE_LOCKIN_QUANTITY" /> </TD>
<TD><xsl:value-of select="LOCKIN_REASON_CODE" /> </TD>
<TD><xsl:value-of select="LOCKIN_REASON_DESCRIPTION" /> </TD>
<TD><xsl:value-of select="LOCKIN_EXPIRY_DATE" /> </TD>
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
</xsl:template>
</xsl:stylesheet>

  
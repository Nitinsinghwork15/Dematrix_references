<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

 function setReturnValue(ClientId,ClientName)
{
	document.all("txtClientId").value  = ClientId.substring(8,16);
	document.all("txtClientName").value= ClientName;
	
	document.all("RemoveExempt").disabled=false;
}


</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> CLIENT ID </TH>
<TH> ENTRY BY </TH>
<TH> ENTRY ON </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ExemptedClients">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="FIRST_HOLDER_NAME" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="ENTRY_BY"/> </TD>
<TD><xsl:value-of select="ENTRY_ON"/> </TD>

</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
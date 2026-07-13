<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>

var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 


function chkSnd(flag)
{
	if(flag==true)
	{
	RlsCount = RlsCount + 1;
	}
	else
	{
	RlsCount = RlsCount - 1;
	}
	if(RlsCount == 0)
	{
	document.all("cmdSend").disabled="disabled";
	}
	else
	{
	document.all("cmdSend").disabled=false;
	}
}

</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID</TH>
<TH> CLIENT ID</TH>
<TH> NAME </TH>
<TH> SEND<br/>
<INPUT TYPE="checkbox" ID="chkSelectAll" Name="chkSelectAll" >
<xsl:attribute name="onclick">SelectAll();
</xsl:attribute>
</INPUT>
</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DISPATCH">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<TD> <xsl:value-of select="ID"/>  </TD>
<TD> <xsl:value-of select="CLIENT_ID"/>  </TD>
<TD> <xsl:value-of select="CLIENT_NAME"/> </TD>
<TD align="center"> 
<INPUT TYPE="checkbox" ID="chkSend" Name="chkSend" >
<xsl:attribute name="VALUE"><xsl:value-of select="DRN" />
</xsl:attribute>
<xsl:attribute name="onclick">chkSnd(this.checked);
</xsl:attribute>
</INPUT>
</TD>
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
}
</script>

</font>
</xsl:template>
</xsl:stylesheet>

  
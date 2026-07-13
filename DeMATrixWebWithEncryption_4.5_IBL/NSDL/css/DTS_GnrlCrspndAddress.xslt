<?xml version="1.0" ?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
var ConsignCount = 0;
var lastRowSelected = null; 
function disableConsignNo(v1)
{
	v1 = "txt"+v1;
	if(document.all("lstDispatchMode").value != "2")
	{
	document.all(v1).disabled="disabled";
	document.all(v1).value="XX";
	}
}

function setCodeConsign(Code,consign)
{ 
  var ele= document.getElementById(Code);
  ele.value=Code+"$"+consign;
}
</script>
<font size="1">
<div style="OVERFLOW: auto; HEIGHT: 210px">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> SR No</TH>
<TH>CONSIGNMENT NO </TH>
<TH> CODE / ID</TH>
<TH> NAME &amp; ADDRESS </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DISPATCH">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="style">cursor:hand </xsl:attribute>
<font size="2">
<TD> <xsl:value-of select="ID"/>  </TD>
<TD> <INPUT TYPE="checkbox" name="chkConsignment" checked="true" style="display:none">
	 <xsl:attribute name="id"><xsl:value-of select="CODE" />
	 </xsl:attribute>
	 <xsl:attribute name="VALUE"><xsl:value-of select="CODE" />$NA</xsl:attribute>
	 </INPUT>
	 
	<input type="text" class="inputtext" style="height:20px;width=135px"  maxLength="20" onkeypress="eventHandler('STRING');">
	 <xsl:attribute name="id">txt<xsl:value-of select="CODE" />
	 </xsl:attribute>
	 <xsl:attribute name="name"><xsl:value-of select="CODE" />
	 </xsl:attribute>
	 <xsl:attribute name="title">CONSIGNMENT NO</xsl:attribute>
	 <xsl:attribute name="onchange">setCodeConsign(this.name,this.value);
	 </xsl:attribute>
	  </input> 
	 
 </TD>
<TD> <xsl:value-of select="CODE"/>  </TD>
<TD> <b><xsl:value-of select="NAME"/> </b><br/>
	<xsl:value-of select="ADDRESS1"/> <br/>
	<xsl:value-of select="ADDRESS2"/> <br/>
	<xsl:value-of select="ADDRESS3"/> <br/>
	<xsl:value-of select="ADDRESS4"/> <br/>
	<xsl:value-of select="PIN"/> 
</TD>
</font>
</TR>
<script>disableConsignNo('<xsl:value-of select="CODE" />');
 </script>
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
</div>
</font>
</xsl:template>
</xsl:stylesheet>

  
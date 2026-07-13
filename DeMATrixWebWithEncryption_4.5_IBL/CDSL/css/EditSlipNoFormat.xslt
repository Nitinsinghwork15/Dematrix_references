<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script> 
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;
function setReturnValue(FormatId,InstCode,SeriesLen,NumberLen,TotalLen,Count1,Instruction)
{
	document.all("txtFormatId").value=FormatId;
	document.all("txtInstruction").value=Instruction;
	document.all("txtSeriesLen").value=SeriesLen;
	document.all("txtNumberLen").value=NumberLen;
	

	if(Count1 == '')
	{
	document.all("cmdUpdate").disabled=false;
	document.all("cmdDelete").disabled=false;
	}
	else
	{
	document.all("cmdUpdate").disabled="disabled";
	document.all("cmdDelete").disabled="disabled";
	}
}
</script> 
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">

<TR>
<TH rowspan="2">SR NO</TH>
<TH rowspan="2">FORMAT ID</TH>
<TH rowspan="2">INSTRUCTION</TH>
<TH colspan="3">PART LENGTH</TH>
<TH rowspan="2">CREATED BY </TH>
<TH rowspan="2"> IS USED </TH>
</TR>
<TR>
<TH>SERIES</TH>
<TH>NUMBER</TH>
<TH>TOTAL</TH>
</TR>


</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table1">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="SLIP_NO_FORMAT_ID"/>','<xsl:value-of select="INST_CODE"/>','<xsl:value-of select="SERIES_PART_LEN"/>','<xsl:value-of select="NUMBER_LEN"/>','<xsl:value-of select="TOTAL_LEN"/>','<xsl:value-of select="COUNT1"/>','<xsl:value-of select="INST_DESC"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="ID"/>  </TD>
<TD><xsl:value-of select="SLIP_NO_FORMAT_ID"/>  </TD>
<TD><xsl:value-of select="INST_DESC"/>  </TD>
<TD><xsl:value-of select="SERIES_PART_LEN"/>  </TD>
<TD><xsl:value-of select="NUMBER_LEN"/>  </TD>
<TD><xsl:value-of select="TOTAL_LEN"/>  </TD>
<TD><xsl:value-of select="CREATED_BY"/>  </TD>
<TD>
<xsl:choose>
<xsl:when test="COUNT1[. != '']">
YES
</xsl:when>
<xsl:otherwise>
NO
</xsl:otherwise>
</xsl:choose>
</TD>

</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
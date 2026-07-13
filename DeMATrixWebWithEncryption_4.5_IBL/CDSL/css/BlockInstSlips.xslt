<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RlsCount = 0 ;
var RcvdHo=0;
var retVal = new Object();
var lastRowSelected = null; 
function setReturnValue()
{
	

}

</script>

<font size="1">

<TABLE BORDER="1" WIDTH="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR ALIGN="Left" BGCOLOR="SILVER">
	<TD>Sr No.</TD>
	<TD>Client Id</TD>
	<TD>Client Name</TD>
	<TD>Instruction</TD>
	<TD>Slip Series</TD>
	<TD>Slip No</TD>
	<TD>Issue Date</TD>
	<TD>Block <INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" />  </TD>
</TR>



<xsl:for-each select="NewDataSet/UnusedSlips">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue();

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="ID"/>  </TD>
<TD> <xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="NAME"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION"/></TD>
<TD><xsl:value-of select="SLIP_SERIES"/>  </TD>
<TD><xsl:value-of select="SLIP_NO"/>  </TD>
<TD><xsl:value-of select="ISSUED_ON"/></TD>
<TD><xsl:choose>	
	<xsl:when test="STATUS[. = 'Consumed']">
		CONSUMED	
	</xsl:when>
	<xsl:when test="STATUS[. = 'Block']">
		BLOCK	
	</xsl:when>
	<xsl:otherwise>
		<INPUT TYPE="checkbox" ID="chkBlockSlip" Name="chkBlockSlip" >
		<xsl:attribute name="VALUE"><xsl:value-of select="INST_CODE" />|<xsl:value-of select="SLIP_SERIES"/>~<xsl:value-of select="SLIP_NO"/>^<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
		
		</INPUT>
	</xsl:otherwise>
	</xsl:choose>
	</TD>

</TR>

</xsl:for-each>



</THEAD>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
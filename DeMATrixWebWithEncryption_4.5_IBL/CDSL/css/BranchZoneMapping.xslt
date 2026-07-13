<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script> 
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;
function setValues(BranchCode, BranchName, ZoneCode,ZoneName)
{
	document.all("txtBranchCode").value	=	BranchCode;
	document.all("txtBranchName").value	=	BranchName;
	document.all("txtZoneCode").value	=	ZoneCode;
	document.all("txtZoneName").value	=	ZoneName;	
	if(ZoneCode != "")
	{
		document.all("cmdSave").disabled = true;
		document.all("cmdUpdate").disabled = false;
		document.all("cmdDelete").disabled = false;
	}
	else
	{
		document.all("cmdSave").disabled = false;
		document.all("cmdUpdate").disabled = true;
		document.all("cmdDelete").disabled = true;
	}
}
</script> 
<table width="100%" border="1">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH width="15%">Branch Code</TH>
<TH width="45%">Branch Name</TH>
<TH width="15%">Zone Code</TH>
<TH> Zone Name</TH>
</TR>
</THEAD>
<TBODY>
	<xsl:for-each select="NewDataSet/Table">
		<TR class="XMLgridRow">
			<xsl:attribute name="style">cursor:hand</xsl:attribute>
			<xsl:attribute name="onclick">
				setValues(
				'<xsl:value-of select="BRANCH_CODE"/>',
				'<xsl:value-of select="BRANCH_NAME"/>',
				'<xsl:value-of select="ZONE_ID"/>',
				'<xsl:value-of select="ZONE_NAME"/>'
				);
				if(lastRowSelected != null)
					lastRowSelected.className="XMLgridRow" ;
				this.className="XMLgridRow_selected";
				lastRowSelected = this;
			</xsl:attribute>

			<TD><xsl:value-of select="BRANCH_CODE"/></TD>
			<TD><xsl:value-of select="BRANCH_NAME"/>  </TD>
			<TD><xsl:value-of select="ZONE_ID"/>  </TD>
			<TD><xsl:value-of select="ZONE_NAME"/>  </TD>
		</TR>	
	</xsl:for-each>
</TBODY>
</table>
</xsl:template>
</xsl:stylesheet>
  
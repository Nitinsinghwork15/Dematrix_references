<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script> 
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;
function setReturnValue(InstCode,LocationId,LocationName,Description,Reorderlevel,Safetylevel,LastModifiedBy,LastModifiedOn)
{
	document.all("txtLvlInstCode").value=InstCode;
	document.all("txtLocationId1").value=LocationId;
	document.all("txtLocationName1").value=LocationName;
	document.all("txtLvlInstruction").value=Description;
	document.all("txtReorderLevel").value=Reorderlevel;
	document.all("txtSafetyLevel").value=Safetylevel;
	if((Reorderlevel == '') ||(Safetylevel == '') )
	{
		document.all("cmdSavelvls").disabled=false;
		document.all("cmdSaveLevel").disabled="disabled";
	}
	else
	{
		document.all("cmdSaveLevel").disabled=false;
		document.all("cmdSavelvls").disabled="disabled";
	}
	
	document.all("hdnLastLevelModifiedOn").value= LastModifiedOn;
	
}
</script> 
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TD>INST CODE</TD>
<TD>DESCRIPTION</TD>
<TD>REORDER LEVEL</TD>
<TD>SAFETY LEVEL</TD>
<TD> MODIFIED BY</TD>
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table1">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="INST_CODE"/>','<xsl:value-of select="LOCATION_ID"/>',"<xsl:value-of select="LOCATION_NAME"/>",'<xsl:value-of select="DESCRIPTION"/>','<xsl:value-of select="REORDER_LEVEL"/>','<xsl:value-of select="SAFETY_LEVEL"/>','<xsl:value-of select="LAST_MODIFIED_BY"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<TD><xsl:value-of select="INST_CODE"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
<TD><xsl:value-of select="REORDER_LEVEL"/>  </TD>
<TD><xsl:value-of select="SAFETY_LEVEL"/>  </TD>
<TD><xsl:value-of select="LAST_MODIFIED_BY"/></TD>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>
  
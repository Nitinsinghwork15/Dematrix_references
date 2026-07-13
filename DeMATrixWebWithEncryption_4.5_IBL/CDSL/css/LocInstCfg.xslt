<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script> 
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;
function setReturnValue(InstCode,LocationId,LocationName,Description,DeadlineDays,LastModifiedBy,LastModifiedOn,MaxDays,LeadTimeHrs,LeadTimeMins)
{
	document.all("txtLvlInstCode").value=InstCode;
	document.all("txtLocationId1").value=LocationId;
	document.all("txtLocationName1").value=LocationName;
	document.all("txtLvlInstruction").value=Description;
	document.all("txtDeadlineDays").value=DeadlineDays;
	document.all("txtMaxDays").value=MaxDays;
	document.all("txtLeadTimeHrs").value=LeadTimeHrs;
	document.all("txtLeadTimeMins").value=LeadTimeMins;
	if(DeadlineDays == '') 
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
<TD rowspan="2">INST CODE</TD>
<TD rowspan="2">DESCRIPTION</TD>
<TD rowspan="2">DEADLINE DAYS</TD>
<TD rowspan="2">MAX EXEC DAYS</TD>
<TD colspan="2">LEAD TIME</TD>
<TD rowspan="2"> MODIFIED BY</TD>
</TR>
<TR>
<TD>ENTRY</TD>
<TD>AUTHO</TD>
</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table1">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="INST_CODE"/>',
'<xsl:value-of select="LOCATION_ID"/>',
"<xsl:value-of select="LOCATION_NAME"/>",
'<xsl:value-of select="DESCRIPTION"/>',
'<xsl:value-of select="DEADLINE_DAYS"/>',
'<xsl:value-of select="LAST_MODIFIED_BY"/>',
'<xsl:value-of select="LAST_MODIFIED_ON"/>',
'<xsl:value-of select="MAX_EXE_DAYS"/>',
'<xsl:value-of select="LEAD_TIME_ENTRY"/>',
'<xsl:value-of select="LEAD_TIME_AUTHO"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<TD><xsl:value-of select="INST_CODE"/>  </TD>
<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
<TD><xsl:value-of select="DEADLINE_DAYS"/>  </TD>
<TD><xsl:value-of select="MAX_EXE_DAYS"/>  </TD>
<TD><xsl:value-of select="LEAD_TIME_ENTRY"/>  </TD>
<TD><xsl:value-of select="LEAD_TIME_AUTHO"/>  </TD>
<TD><xsl:value-of select="LAST_MODIFIED_BY"/></TD>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>
  
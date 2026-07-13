<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script> 
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;
function setValues(InstCode,InstDesc,LATE_INST_TIME,
	LeadTimeHrs,LeadTimeMns,ModBy,ModOn)
{
document.all("txtLeadInstCode").value=InstCode;
document.all("txtLeadInstDesc").value=InstDesc;
//document.all("txtLeadMaxDays").value=MaxDays;
document.all("txtLeadHrs").value=LeadTimeHrs.substr(0,2);
document.all("txtNormMin").value=LeadTimeHrs.substr(3,2);

document.all("txtLeadMins").value=LeadTimeMns.substr(0,2);
document.all("txtSplMin").value=LeadTimeMns.substr(3,2);

if(LATE_INST_TIME!="")
{
	document.all("txtLateHrs").value=LATE_INST_TIME.substr(0,2);
	document.all("txtLateMin").value=LATE_INST_TIME.substr(3,2);
}
else
{
	document.all("txtLatbeHrs").value="";
	document.all("txtLateMin").value="";
}


}
</script> 
<table width="100%" border="1">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH rowspan="2" width="60%">INSTRUCTION</TH>
<TH rowspan="2">LATE INST TIME</TH>
<TH colspan="2">LEAD TIME</TH>
</TR>
<TR>
<TH>NORMAL</TH>
<TH>SPECIAL</TH>
</TR>
</THEAD>
	<xsl:for-each select="NewDataSet/Table1">
	<xsl:if test="INST_CODE[. != 'GN']">
	<TR class="XMLgridRow">
	<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setValues(
'<xsl:value-of select="INST_CODE"/>',
'<xsl:value-of select="DESCRIPTION"/>',
'<xsl:value-of select="substring(LATE_INST_TIME,12,8)"/> ',
'<xsl:value-of select="substring(NORMAL_DEADLINE_TIME,12,8)"/>',
'<xsl:value-of select="substring(SPECIAL_DEADLINE_TIME,12,8)"/>',
'<xsl:value-of select="LAST_MODIFIED_BY"/>',
'<xsl:value-of select="LAST_MODIFIED_ON"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

	<TD><xsl:value-of select="DESCRIPTION"/>  </TD>
	<TD><xsl:value-of select="substring(LATE_INST_TIME,12,8)"/>  </TD>
	<TD><xsl:value-of select="substring(NORMAL_DEADLINE_TIME,12,8)"/>  </TD>
	<TD><xsl:value-of select="substring(SPECIAL_DEADLINE_TIME,12,8)"/>  </TD>
	</TR>
	</xsl:if>
	</xsl:for-each>
</table>
</xsl:template>
</xsl:stylesheet>
  
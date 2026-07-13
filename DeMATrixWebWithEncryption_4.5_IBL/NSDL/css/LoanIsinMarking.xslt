<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;

function setReturnValue(IDENTITY_KEY,ISIN,SCRIP_NAME,HAIR_CUT_PERCENT,MAX_CAP,AVAIBILITY,BO_STATUS,FROM_DATE,TO_DATE,BUSINESS_DATE,ENTRY_BY,ENTRY_ON,AUTHORISED_BY,AUTHORISED_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,BO_STATUS_DESC)
{
	
document.all("txtId").style.display	="block";
document.all("lblId").style.display	="block";

document.all("txtStatus").style.display	="block";
document.all("lblStatus").style.display	="block";

document.all("txtAvailable").style.display	="inline";
document.all("lblAvaibility").style.display	="inline";

document.all("txtEntryByOn").style.display	="block";
document.all("lblEntryByOn").style.display	="block";

document.all("txtAuthoByOn").style.display ="block";
document.all("lblAuthoriseByOn").style.display	="block";

document.all("txtLastModByOn").style.display="block";
document.all("lblLastModifiedByOn").style.display="block";


document.all("cmdSave").style.display	="none";
document.all("cmdClearDetails").style.display	="none";	
document.all("cmdNew").style.display	="inline";	
document.all("txtId").value  = IDENTITY_KEY
document.all("txtISIN").value = ISIN;
document.all("txtScripName").value = SCRIP_NAME;
document.all("txtFromDate").value  = FROM_DATE;
document.all("txtToDate").value  = TO_DATE;
document.all("hdnClosureDate").value  = TO_DATE;

document.all("txtHairCut").value  = HAIR_CUT_PERCENT;
document.all("txtMaxCap").value  = MAX_CAP;
document.all("txtStatus").value  = BO_STATUS_DESC;


document.all("hdnBoStatus").value  = BO_STATUS;

document.all("txtEntryByOn").value = ENTRY_BY + " On "+  ENTRY_ON;
//alert(AUTHORISED_BY);
if(AUTHORISED_BY != "")
{
document.all("txtAuthoByOn").value = AUTHORISED_BY  + " On "+AUTHORISED_ON;
}
else
{
	document.all("txtAuthoByOn").value = "";
}
document.all("txtLastModByOn").value = LAST_MODIFIED_BY + " On "+ LAST_MODIFIED_ON;

if(AVAIBILITY == "Y")
{
	document.all("txtAvailable").value  = "YES";
}
else 
{
	document.all("txtAvailable").value  = "NO";
}

if(BO_STATUS == 1001)
{
	document.all("cmdUpdate").style.display	="inline";
	document.all("cmdAuthorise").style.display="inline";
	document.all("cmdCancel").style.display="inline";
	document.all("cmdUnmark").style.display="inline";
	document.all("cmdDelete").style.display="inline";
}
if(BO_STATUS == 1002)
{
	document.all("cmdUpdate").style.display	="inline";
	document.all("cmdUnmark").style.display="inline";
	document.all("cmdAuthorise").style.display="none";
	document.all("cmdDelete").style.display="none";
	document.all("cmdCancel").style.display="none";
}
if(BO_STATUS == 1003)
{
	document.all("cmdUpdate").style.display	="inline";
	document.all("cmdUpdate").style.display	="none";
	document.all("cmdAuthorise").style.display="none";
	document.all("cmdCancel").style.display="none";
	document.all("cmdUnmark").style.display="none";
	document.all("cmdDelete").style.display="none";
}

document.all("hdnLastModifiedOn").value  = LAST_MODIFIED_ON;
	

}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> ISIN </TH>
<TH> SCRIP NAME </TH>
<TH> HAIR CUT % </TH>
<TH> BO STATUS </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/LOAN_ALLOWED_ISIN">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="IDENTITY_KEY"/>','<xsl:value-of select="ISIN"/>',
'<xsl:value-of select="SCRIP_NAME"/>','<xsl:value-of select="HAIR_CUT_PERCENT"/>',
'<xsl:value-of select="MAX_CAP"/>','<xsl:value-of select="AVAIBILITY"/>',
'<xsl:value-of select="BO_STATUS"/>','<xsl:value-of select="FROM_DATE"/>',
'<xsl:value-of select="TO_DATE"/>','<xsl:value-of select="BUSINESS_DATE"/>',
'<xsl:value-of select="ENTRY_BY"/>','<xsl:value-of select="ENTRY_ON"/>',
'<xsl:value-of select="AUTHORISED_BY"/>','<xsl:value-of select="AUTHORISED_ON"/>',
'<xsl:value-of select="LAST_MODIFIED_BY"/>','<xsl:value-of select="LAST_MODIFIED_ON"/>',
'<xsl:value-of select="BO_STATUS_DESC"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="IDENTITY_KEY"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="SCRIP_NAME"/>  </TD>
<TD><xsl:value-of select="HAIR_CUT_PERCENT"/>  </TD>
<TD><xsl:value-of select="BO_STATUS_DESC"/>  </TD>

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
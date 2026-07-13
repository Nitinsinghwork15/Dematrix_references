<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
			
function setReturnValue(SERIAL_NO,SIGNATORY_NAME,SIGNATORY_UID_DID,SIGNATORY_UID,RELATION_WITH_APPLICANT,RELATION_WITH_APPLICANT_OTHERS,SIGNATORY_PAN,SIGNATORY_POLITICAL_CONNECTION,PERM_ADDRESS_LINE_1,PERM_ADDRESS_LINE_2,PERM_ADDRESS_LINE_3,PERM_CITY,PERM_PIN,PERM_STATE,PERM_STATE_OTHERS,PERM_COUNTRY,PERM_COUNTRY_OTHERS,SIGNATORY_PAN_EXEMPTION_PROOF)
{ 
		document.all("hdn_SERIAL_NO").value=SERIAL_NO;
		document.all("SIGNATORY_NAME").value=SIGNATORY_NAME;
		document.all("SIGNATORY_UID_DID").value=SIGNATORY_UID_DID;
		document.all("SIGNATORY_UID").value=SIGNATORY_UID;
		document.all("RELATION_WITH_APPLICANT").value=RELATION_WITH_APPLICANT;
		document.all("RELATION_WITH_APPLICANT_OTHERS").value=RELATION_WITH_APPLICANT_OTHERS;
		document.all("SIGNATORY_PAN").value=SIGNATORY_PAN;
		document.all("SIGNATORY_POLITICAL_CONNECTION").value=SIGNATORY_POLITICAL_CONNECTION;
		document.all("PERM_ADDRESS_LINE_1").value=PERM_ADDRESS_LINE_1;
		document.all("PERM_ADDRESS_LINE_2").value=PERM_ADDRESS_LINE_2;
		document.all("PERM_ADDRESS_LINE_3").value=PERM_ADDRESS_LINE_3;
		document.all("PERM_CITY").value=PERM_CITY;
		document.all("PERM_PIN").value=PERM_PIN;
		document.all("PERM_STATE").value=PERM_STATE;
		document.all("PERM_STATE_OTHERS").value=PERM_STATE_OTHERS;
		document.all("PERM_COUNTRY").value=PERM_COUNTRY;
		document.all("PERM_COUNTRY_OTHERS").value=PERM_COUNTRY_OTHERS;
		if(SIGNATORY_PAN)
		{
			document.all("SIGNATORY_PAN_EXEMPTION_PROOF").value=0;
			document.all("SIGNATORY_PAN_EXEMPTION_PROOF").disabled=true;
		}
		else			
		{
			document.all("SIGNATORY_PAN_EXEMPTION_PROOF").value=SIGNATORY_PAN_EXEMPTION_PROOF;
		}
		document.all("cmdSave").innerText="Update";
		document.all("hdnIsSaveOrUpdateSignatory").value="Update";
		
		if(document.all("cmdDelete"))
		document.all("cmdDelete").style.display="inline";
		
}


</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> Sr.No.</TH>
<TH> SIGNATORY NAME </TH>
<TH> DID</TH>
<TH> UID </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="KRADATA1/KRADATA1">
<script> RecordCount = RecordCount + 1;</script>
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="SERIAL_NO" />','<xsl:value-of select="SIGNATORY_NAME" />','<xsl:value-of select="SIGNATORY_UID_DID" />','<xsl:value-of select="SIGNATORY_UID" />','<xsl:value-of select="RELATION_WITH_APPLICANT" />','<xsl:value-of select="RELATION_WITH_APPLICANT_OTHERS" />','<xsl:value-of select="SIGNATORY_PAN" />','<xsl:value-of select="SIGNATORY_POLITICAL_CONNECTION" />','<xsl:value-of select="PERM_ADDRESS_LINE_1" />','<xsl:value-of select="PERM_ADDRESS_LINE_2" />','<xsl:value-of select="PERM_ADDRESS_LINE_3" />','<xsl:value-of select="PERM_CITY" />','<xsl:value-of select="PERM_PIN" />','<xsl:value-of select="PERM_STATE" />','<xsl:value-of select="PERM_STATE_OTHERS" />','<xsl:value-of select="PERM_COUNTRY" />','<xsl:value-of select="PERM_COUNTRY_OTHERS" />','<xsl:value-of select="SIGNATORY_PAN_EXEMPTION_PROOF" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<TD><xsl:value-of select="SERIAL_NO"/> </TD>
<TD><xsl:value-of select="SIGNATORY_NAME"/> </TD>
<TD><xsl:value-of select="SIGNATORY_UID_DID"/> </TD>
<TD><xsl:value-of select="SIGNATORY_UID"/> </TD>
<TD style="display:none" ><xsl:value-of select="RELATION_WITH_APPLICANT"/> </TD>
<TD style="display:none" ><xsl:value-of select="RELATION_WITH_APPLICANT_OTHERS"/> </TD>
<TD style="display:none" ><xsl:value-of select="SIGNATORY_PAN"/> </TD>
<TD style="display:none" ><xsl:value-of select="SIGNATORY_POLITICAL_CONNECTION"/> </TD>
<TD style="display:none" ><xsl:value-of select="PERM_ADDRESS_LINE_1"/> </TD>
<TD style="display:none" ><xsl:value-of select="PERM_ADDRESS_LINE_2"/> </TD>
<TD style="display:none" ><xsl:value-of select="PERM_ADDRESS_LINE_3"/> </TD>
<TD style="display:none" ><xsl:value-of select="PERM_CITY"/> </TD>
<TD style="display:none" ><xsl:value-of select="PERM_PIN"/> </TD>
<TD style="display:none" ><xsl:value-of select="PERM_STATE"/> </TD>
<TD style="display:none" ><xsl:value-of select="PERM_STATE_OTHERS"/> </TD>
<TD style="display:none" ><xsl:value-of select="PERM_COUNTRY"/> </TD>
<TD style="display:none" ><xsl:value-of select="PERM_COUNTRY_OTHERS"/> </TD>
<TD style="display:none" ><xsl:value-of select="SIGNATORY_PAN_EXEMPTION_PROOF"/> </TD>
</TR>

</xsl:for-each>
<TR>
</TR>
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

  
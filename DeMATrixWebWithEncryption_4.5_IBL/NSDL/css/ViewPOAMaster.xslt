<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output cdata-section-elements="t"
  omit-xml-declaration="yes" indent="yes"/>

<xsl:template match="/">


<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var drn="";
var User_ID="";
var RlsCount = 0 ;
var Mode = "" ;
					
function setReturnValue
(	
	POA_ID,POA_TYPE,POA_NAME,POA_SHORT_NAME,POA_DESCRIPTION,MIN_NO_OF_SIGNATORY,
	TOTAL_NO_OF_SIGNATORY,POA_STATUS,POA_ACTIVATION_DATE,POA_CLOSURE_SUSPENSION_DATE,POA_REMARK,REMARKS,ENTRY_BY,ENTRY_ON,
	AUTHO_BY,AUTHO_ON,LAST_MODIFIED_BY,LAST_MODIFIED_ON,POA_SIGNATURE_TYPE
)
{
		 
		document.all("txtPOAID").value = POA_ID;
		document.all("txtPOAVName").value = POA_NAME;
		document.all("txtPOAShrtName").value = POA_SHORT_NAME;
		document.all("txtPOADesc").value = POA_DESCRIPTION;
		
		if(POA_ACTIVATION_DATE!="")
			document.all("txtActivationDate").value=POA_ACTIVATION_DATE;
		
		if(POA_CLOSURE_SUSPENSION_DATE!="")	
			document.all("txtClosureSuspensionDate").value=POA_CLOSURE_SUSPENSION_DATE;
		
		if(REMARKS!="")	
		document.all("txtRemarks").value=REMARKS;
		else
		document.all("txtRemarks").value=POA_REMARK;
		document.all("txtPOAStatus").value=POA_STATUS;
		document.all("txtEntryBy").value = ENTRY_BY;
		document.all("txtEntryOn").value = ENTRY_ON;
		document.all("txtModifiedBy").value = LAST_MODIFIED_BY;
		document.all("txtModifiedOn").value = LAST_MODIFIED_ON;
		
		if(POA_TYPE=="Corporate")
		{
			document.all("TotalSignatories").style.display="INLINE";
			document.all("MinSignatories").style.display="INLINE";
			document.all("MappingDetails").style.display="INLINE";
			document.all("txtTotalSignatories").value = TOTAL_NO_OF_SIGNATORY;
			document.all("txtMinNoOfSignatories").value = MIN_NO_OF_SIGNATORY;
		}
		else		
		{
			document.all("TotalSignatories").style.display="NONE";
			document.all("MinSignatories").style.display="NONE";
			document.all("MappingDetails").style.display="NONE";
			document.all("txtTotalSignatories").value = "";
			document.all("txtMinNoOfSignatories").value = "";
		}
		
		document.all("spnPOAType").innerText= POA_TYPE;
		if(POA_TYPE=="Corporate")
		{
			document.all("spnSignatureType").innerText= "";
		}
		else
		{
			document.all("spnSignatureType").innerText= "Signature Type :"+POA_SIGNATURE_TYPE;
		}
		 
		if(POA_TYPE=="Corporate")
		{
			getSignatoryLinkings(POA_ID);
		}
		else
		{
		document.all("ShowXslt").innerHTML = "";
		}
}
					


</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>POA ID<br/> Type</TH>   
	<TH>NAME</TH>   
	<TH>Activation DATE/<br/>Closure Date</TH>
	<TH>Status</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/POADetails">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="POA_ID"/>',
'<xsl:value-of select="POA_TYPE"/>',
'<xsl:value-of select="POA_NAME"/>',
'<xsl:value-of select="POA_SHORT_NAME"/>',
'<xsl:value-of select="POA_DESCRIPTION"/>',
'<xsl:value-of select="MIN_NO_OF_SIGNATORY"/>',
'<xsl:value-of select="TOTAL_NO_OF_SIGNATORY"/>',
'<xsl:value-of select="POA_STATUS"/>',
'<xsl:value-of select="POA_ACTIVATION_DATE"/>',
'<xsl:value-of select="POA_CLOSURE_SUSPENSION_DATE"/>',
'<xsl:value-of select="POA_REMARK"/>',
'<xsl:value-of select="REMARKS"/>',
'<xsl:value-of select="ENTRY_BY"/>',
'<xsl:value-of select="ENTRY_ON"/>',
'<xsl:value-of select="AUTHO_BY"/>',
'<xsl:value-of select="AUTHO_ON"/>',
'<xsl:value-of select="LAST_MODIFIED_BY"/>',
'<xsl:value-of select="LAST_MODIFIED_ON"/>',
'<xsl:value-of select="POA_SIGNATURE_TYPE"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
	<TD><xsl:value-of select="POA_ID"/> <br/> <xsl:value-of select="POA_TYPE"/></TD>
	<TD><xsl:value-of select="POA_NAME" disable-output-escaping="yes"/>
	
	</TD>
	<td><xsl:value-of select="POA_ACTIVATION_DATE"/><br/> <xsl:value-of select="POA_CLOSURE_SUSPENSION_DATE"/></td>
	<td><xsl:value-of select="POA_STATUS"/></td>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  
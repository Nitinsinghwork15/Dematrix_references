<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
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
	ID,INTERMEDIARY_NAME,CATEGORY,SEBI_REG_NO,PRINCIPAL_OFFICERS_NAME,PRINCIPAL_OFFICERS_DESIGNATION,FIU_ID,ADDRESS_1,
	ADDRESS_2,ADDRESS_3,ADDRESS_4,ADDRESS_5,PINCODE,PHONE,FAX,EMAIL
)
{
		document.all("HdnSrNo").value = ID;
		document.all("txtNameOfIntermediary").value = INTERMEDIARY_NAME;
		document.all("txtIntermediaryCategory").value = CATEGORY;
		document.all("txtSEBIRegNo").value = SEBI_REG_NO;
		document.all("txtPrincipalOffcrName").value = PRINCIPAL_OFFICERS_NAME;
		document.all("txtDesignation").value=PRINCIPAL_OFFICERS_DESIGNATION;
		document.all("txtFIUINDId").value=FIU_ID;
		document.all("txtAddress").value=ADDRESS_1;
		document.all("txtStreetRd").value=ADDRESS_2;
		document.all("txtLocality").value=ADDRESS_3;
		document.all("txtCityTownDist").value=ADDRESS_4;
		document.all("txtStateCountry").value=ADDRESS_5;
		document.all("txtPinCode").value=PINCODE;
		document.all("txtTelNo").value=PHONE;
		document.all("txtFax").value=FAX;
		document.all("txtEmail").value=EMAIL;
		document.all("cmdSave").disabled=true;
		document.all("cmdModify").disabled=false;
}
					


</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Sr No.</TH> 
	<TH>Name Of Intermediary</TH> 
	<TH>Category</TH>   
	<TH>SEBI Regi No.</TH> 
	<TH>FIU-ID</TH>   
	<TH>Principal Offr name</TH>
	<TH>Desg</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/PMLADetails">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="ID"/>',
'<xsl:value-of select="INTERMEDIARY_NAME"/>',
'<xsl:value-of select="CATEGORY"/>',
'<xsl:value-of select="SEBI_REG_NO"/>',
'<xsl:value-of select="PRINCIPAL_OFFICERS_NAME"/>',
'<xsl:value-of select="PRINCIPAL_OFFICERS_DESIGNATION"/>',
'<xsl:value-of select="FIU_ID"/>',
'<xsl:value-of select="ADDRESS_1"/>',
'<xsl:value-of select="ADDRESS_2"/>',
'<xsl:value-of select="ADDRESS_3"/>',
'<xsl:value-of select="ADDRESS_4"/>',
'<xsl:value-of select="ADDRESS_5"/>',
'<xsl:value-of select="PINCODE"/>',
'<xsl:value-of select="PHONE"/>',
'<xsl:value-of select="FAX"/>',
'<xsl:value-of select="EMAIL"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">

	<TD><xsl:value-of select="ID"/> </TD>
	<TD><xsl:value-of select="INTERMEDIARY_NAME"/> </TD>
	<TD><xsl:value-of select="CATEGORY"/> </TD>
	<TD><xsl:value-of select="SEBI_REG_NO"/></TD>
	<TD><xsl:value-of select="FIU_ID"/></TD>
	<TD><xsl:value-of select="PRINCIPAL_OFFICERS_NAME"/></TD>
	<TD><xsl:value-of select="PRINCIPAL_OFFICERS_DESIGNATION"/></TD>
	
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

  
  
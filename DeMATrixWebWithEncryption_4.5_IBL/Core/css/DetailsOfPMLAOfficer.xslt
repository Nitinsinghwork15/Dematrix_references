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
	IDS,INTERMEDIARY_NAME,CATEGORY,SEBI_REG_NO,PRINCIPAL_OFFICERS_NAME,PRINCIPAL_OFFICERS_DESIGNATION,FIU_ID,ADDRESS_1,
	ADDRESS_2,ADDRESS_3,ADDRESS_4,ADDRESS_5,PINCODE,PHONE,FAX,EMAIL,OFFICERS_CATEGORY,DeMATrix_UserId
)
{
		document.getElementById("HdnSrNo").value = IDS;
		document.getElementById("txtNameOfIntermediary").value = INTERMEDIARY_NAME;
		document.getElementById("txtIntermediaryCategory").value = CATEGORY;
		document.getElementById("txtSEBIRegNo").value = SEBI_REG_NO;
		document.getElementById("txtPrincipalOffcrName").value = PRINCIPAL_OFFICERS_NAME;
		document.getElementById("txtDesignation").value=PRINCIPAL_OFFICERS_DESIGNATION;
		document.getElementById("txtFIUINDId").value=FIU_ID;
		document.getElementById("txtAddress").value=ADDRESS_1;
		document.getElementById("txtStreetRd").value=ADDRESS_2;
		document.getElementById("txtLocality").value=ADDRESS_3;
		document.getElementById("txtCityTownDist").value=ADDRESS_4;
		document.getElementById("txtStateCountry").value=ADDRESS_5;
		document.getElementById("txtPinCode").value=PINCODE.trim();
		document.getElementById("txtTelNo").value=PHONE.trim();
		document.getElementById("txtFax").value=FAX;
		document.getElementById("txtEmail").value=EMAIL;
		document.getElementById("ddlofficertype").value=OFFICERS_CATEGORY;
		document.getElementById("txtdematrixuserid").value=DeMATrix_UserId;
		document.getElementById("cmdSave").disabled=true;
		document.getElementById("cmdModify").disabled=false;
}
		
				


</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%" style="table-layout:fixed">
<THEAD BGCOLOR="SILVER">
	<TH style="width:8%" >Sr No.</TH> 
	<TH style="width:15%" >Officer Category</TH>
	<TH style="width:15%" >Name Of Intermediary</TH> 
	<TH style="width:12%">Category</TH>   
	<TH>SEBI Regi No.</TH> 
	<TH>FIU-ID</TH>   
	<TH>Principal Officer Name</TH>
	<TH>Desg</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/PMLADetails">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow" bgcolor="#aabbcc">

	<xsl:attribute name="onmouseover">this.bgColor="#ffffff";
	</xsl:attribute>
	<xsl:attribute name="onmouseout">this.bgColor="#aabbcc";
	</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>


<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="IDS"/>',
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
'<xsl:value-of select="EMAIL"/>',

'<xsl:value-of select="OFFICERS_CATEGORY"/>',
'<xsl:value-of select="DeMATrix_UserId"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">

	<TD align="center"><xsl:value-of select="SR"/> </TD>
	<TD ><xsl:value-of select="OFFICER_CATEGORY"/></TD>
	<TD ><xsl:value-of select="INTERMEDIARY_NAME"/> </TD>
	<TD align="center"><xsl:value-of select="CATEGORY"/> </TD>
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

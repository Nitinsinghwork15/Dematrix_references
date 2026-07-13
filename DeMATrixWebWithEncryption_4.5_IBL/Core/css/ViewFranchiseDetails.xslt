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
	ID,CODE,NAME,ADDRESS1,ADDRESS2,ADDRESS3,ADDRESS4,PINCODE,PHONE,CONTACT,PAN,
	EMAIL,STATUS,ENTRYBY,ENTRYON,AUTHBY,AUTHON
)
{
		document.all("txtFranchiseCode").value=CODE;
		document.all("txtFranchiseName").value=NAME;
		document.all("txtContactPerson").value=CONTACT;
		document.all("txtAddress1").value=ADDRESS1;
		document.all("txtAddress2").value=ADDRESS2;
		document.all("txtAddress3").value=ADDRESS3;
		document.all("txtAddress4").value=ADDRESS4;
		document.all("txtPinCode").value=PINCODE;
		document.all("txtTelNo").value=PHONE;
		document.all("txtPAN").value=PAN;
		document.all("txtEmail").value=EMAIL;
		document.all("txtEntryBy").value=ENTRYBY;
		document.all("txtEntryOn").value=ENTRYON;
		document.all("txtAuthOn").value=AUTHON;
		document.all("txtAuthBy").value=AUTHBY;
		document.all("cmdSave").disabled=true;
		if(STATUS == "1001")
		{
		document.all("cmdUpdate").disabled=false;
		document.all("cmdAuthorise").disabled=false;
		}
		else
		{
		document.all("cmdUpdate").disabled=true;
		document.all("cmdAuthorise").disabled=true;
		}
}
					


</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>SR NO</TH> 
	<TH>FRANCHISE CODE</TH> 
	<TH>FRANCHISE NAME</TH> 
	<TH>STATUS</TH>   
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Franchise">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="ID"/>',
'<xsl:value-of select="FRANCHISE_CODE"/>',
'<xsl:value-of select="FRANCHISE_NAME"/>',
'<xsl:value-of select="FRANCHISE_ADDRESS1"/>',
'<xsl:value-of select="FRANCHISE_ADDRESS2"/>',
'<xsl:value-of select="FRANCHISE_ADDRESS3"/>',
'<xsl:value-of select="FRANCHISE_ADDRESS4"/>',
'<xsl:value-of select="FRANCHISE_PINCODE"/>',
'<xsl:value-of select="FRANCHISE_PHONE"/>',
'<xsl:value-of select="FRANCHISE_CONTACT_PERSON"/>',
'<xsl:value-of select="FRANCHISE_PAN"/>',
'<xsl:value-of select="FRANCHISE_EMAILID"/>',
'<xsl:value-of select="STATUS"/>',
'<xsl:value-of select="ENTRY_BY"/>',
'<xsl:value-of select="ENTRY_ON"/>',
'<xsl:value-of select="AUTHORISED_BY"/>',
'<xsl:value-of select="AUTHORISED_ON"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">

	<TD><xsl:value-of select="ID"/> </TD>
	<TD><xsl:value-of select="FRANCHISE_CODE"/> </TD>
	<TD><xsl:value-of select="FRANCHISE_NAME"/> </TD>
	<TD><xsl:choose>
 <xsl:when test="STATUS[. = 1001]">
Captured
</xsl:when>
 <xsl:when test="STATUS[. = 1002]" >
Authorised
</xsl:when>

<xsl:when test="STATUS[. = 1003]">
	Closed
</xsl:when>
<xsl:otherwise>
	<xsl:value-of select="STATUS"/>
</xsl:otherwise>
</xsl:choose></TD>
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

  
  
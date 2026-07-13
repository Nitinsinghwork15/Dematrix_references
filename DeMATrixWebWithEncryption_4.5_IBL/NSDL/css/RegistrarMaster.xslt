<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;

function setReturnValue(Code,Company_name,ISIN,Registrar,bp_id,Person_incharge,Designation,Registrar_name,Registrar_address,Registrar_address1,Registrar_address2,Registrar_address3,Registrar_address4,Telephone,Fax,Email_1,Email_2,Remarks,StopServiceFlag)
{	
document.all("txtCode").readOnly = true;
document.all("txtCode").value	= Code;
document.all("txtCompanyName").value	= Company_name;
document.all("txtIsin").value = ISIN;	
document.all("txtDPid").value = bp_id ;
document.all("txtRegistrar").value = Registrar ;
document.all("txtPersonIncharge").value = Person_incharge;
document.all("txtDesignation").value = Designation;
document.all("txtName").value  = Registrar_name;
document.all("txtAddress").value  = Registrar_address;
document.all("txtAddress1").value  = Registrar_address1;
document.all("txtAddress2").value  = Registrar_address2;
document.all("txtAddress3").value  = Registrar_address3;
document.all("txtAddress4").value  = Registrar_address4;
document.all("txtTelNo").value  = Telephone;
document.all("txtFax").value = Fax;
document.all("txtEmailId1").value = Email_1.replace(' ', '');
document.all("txtEmailId2").value = Email_2.replace(' ', '');
document.all("txtRemarks").value = Remarks ;

if(StopServiceFlag == "Y")
{
	document.all("chkStopService").checked = true;
}
else
{
	document.all("chkStopService").checked = false;
}
document.all("cmdSave").style.display = "none" ;
document.all("cmdUpdate").style.display = "inline" ;
document.all("cmdDelete").style.display = "inline" ;
document.all("hdnSelType").value = "U";

}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> CODE </TH>
<TH> ISIN </TH>
<TH> BP ID </TH>
<TH> REGISTRAR </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/RegMaster">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="CODE"/>',
'<xsl:value-of select="COMPANY_NAME"/>',
'<xsl:value-of select="ISIN"/>',
'<xsl:value-of select="REGISTRAR"/>',
'<xsl:value-of select="BP_ID"/>',
'<xsl:value-of select="PERSON_INCHARGE"/>',
'<xsl:value-of select="DESIGNATION"/>',
'<xsl:value-of select="REGISTRAR_NAME"/>',
'<xsl:value-of select="REGISTRAR_ADDRESS"/>',
'<xsl:value-of select="REGISTRAR_ADDRESS1"/>',
'<xsl:value-of select="REGISTRAR_ADDRESS2"/>',
'<xsl:value-of select="REGISTRAR_ADDRESS3"/>',
'<xsl:value-of select="REGISTRAR_ADDRESS4"/>',
'<xsl:value-of select="TELEPHONE"/>',
'<xsl:value-of select="FAX"/>',
'<xsl:value-of select="EMAIL_1"/>',
'<xsl:value-of select="EMAIL_2"/>',
'<xsl:value-of select="REMARKS"/>',
'<xsl:value-of select="STOP_SERVICE_FLAG"/>'
);

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="CODE"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="BP_ID"/>  </TD>
<TD><xsl:value-of select="REGISTRAR"/></TD>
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
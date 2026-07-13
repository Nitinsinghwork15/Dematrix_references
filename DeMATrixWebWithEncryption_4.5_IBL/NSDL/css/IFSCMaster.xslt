<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;

function setReturnValue(IFSC_CODE,BANK_CODE,BANK_NAME,BRANCH_NAME,MICR,ADDRESS1,ADDRESS2,ADDRESS3,ADDRESS4,PIN,STATUS_CODE)
{	
document.all("txtIFSCCode").readOnly = true;
document.all("txtIFSCCode").value	= IFSC_CODE;
document.all("txtBankCode").value	= BANK_CODE;
document.all("txtBankName").value = BANK_NAME;	
document.all("txtBranchName").value = BRANCH_NAME ;
document.all("txtMICR").value = MICR ;
document.all("txtAddress1").value  = ADDRESS1;
document.all("txtAddress2").value  = ADDRESS2;
document.all("txtAddress3").value  = ADDRESS3;
document.all("txtAddress4").value  = ADDRESS4;
document.all("txtPin").value  = PIN;
document.all("ddlStatusCode").value = STATUS_CODE;

document.all("cmdSave").style.display = "none" ;
document.all("cmdUpdate").style.display = "inline" ;
document.all("cmdDelete").style.display = "inline" ;
document.all("hdnSelType").value = "Update";

}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH> IFSC CODE </TH>
<TH> BANK CODE </TH>
<TH> BANK NAME </TH>
<TH> BRANCH NAME </TH>
<TH> MICR </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DS_IFSC_MASTER">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="IFSC_CODE"/>',
'<xsl:value-of select="BANK_CODE"/>',
'<xsl:value-of select="BANK_NAME"/>',
'<xsl:value-of select="BRANCH_NAME"/>',
'<xsl:value-of select="MICR"/>',
'<xsl:value-of select="ADDRESS1"/>',
'<xsl:value-of select="ADDRESS2"/>',
'<xsl:value-of select="ADDRESS3"/>',
'<xsl:value-of select="ADDRESS4"/>',
'<xsl:value-of select="PIN"/>',
'<xsl:value-of select="STATUS_CODE"/>'
);

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID"/></TD>
<TD><xsl:value-of select="IFSC_CODE"/></TD>
<TD><xsl:value-of select="BANK_CODE"/></TD>
<TD><xsl:value-of select="BANK_NAME"/></TD>
<TD><xsl:value-of select="BRANCH_NAME"/></TD>
<TD><xsl:value-of select="MICR"/></TD>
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
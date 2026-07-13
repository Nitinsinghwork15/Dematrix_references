<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
					
function setReturnValue(vouchertypecode,vouchertypedesc,debitcode,debitcodetype,creditcode,creditcodetype,debitcodedesc,creditcodedesc)
{	 
		document.all("cmbVoucherType").value=vouchertypecode;
		document.all("hdnVoucherTypeCode").value=vouchertypecode;
		
		document.all("txtAccOrGrpCodeDb").value=debitcode;
		document.all("txtAccOrGrpDescDb").value=debitcodedesc;
		document.all("cmbDebitType").value=debitcodetype;
		document.all("txtAccOrGrpCodeCr").value=creditcode;
		document.all("txtAccOrGrpDescCr").value=creditcodedesc;
		document.all("cmbCreditType").value=creditcodetype;
		document.all("cmdSave").style.display="none";
		document.all("cmdModify").style.display="inline";
		document.all("cmdDelete").style.display="inline";
		document.all("cmdUpdate").style.display="none";
	
		document.all("cmbVoucherType").style.display   = "inline" ;
		document.all("txtVoucherType").style.display   = "inline" ;
		document.all("txtVoucherType").value=vouchertypedesc;
		document.all("cmbDebitType").readOnly   = true ;
		document.all("txtAccOrGrpCodeDb").readOnly   = true ;		
		document.all("txtAccOrGrpDescDb").readOnly = true ;			
		document.all("cmbCreditType").readOnly   = true ;		
		document.all("txtAccOrGrpCodeCr").readOnly = true;		
		document.all("txtAccOrGrpDescCr").readOnly = true;	
		document.all("cmdAccOrGrpCodeDb").readOnly = true;		
		document.all("cmdAccOrGrpCodeCr").readOnly = true;	
		document.all("txtAccOrGrpCodeCr").disabled=false;
		document.all("txtAccOrGrpCodeDb").disabled=false;

		document.all("hdnCreditCode").value=creditcode;
		document.all("hdnDebitCode").value=debitcode;
}

function window_cancel() 
{
  lastRowSelected = null;
  window.returnValue = null;	
  return false;    
}

function window_onunload() 
{
  if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}

function Row_ondblclick()
{
	window_onunload();
}
</script>

<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH rowspan="2">ID</TH>
<TH rowspan="2">Description</TH>    
<TH rowspan="2">Debit Code Type</TH>
<TH rowspan="2">Credit Code Type</TH>

</TR>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/VOUCHER_TYPE_LIST">
 <script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="VOUCHER_TYPE_CODE"/>','<xsl:value-of select="VOUCHER_TYPE_DESCRIPTION"/>','<xsl:value-of select="DEBIT_CODE"/>','<xsl:value-of select="DEBIT_CODE_TYPE"/>','<xsl:value-of select="CREDIT_CODE"/>','<xsl:value-of select="CREDIT_CODE_TYPE"/>','<xsl:value-of select="DEBIT_CODE_DESC"/>','<xsl:value-of select="CREDIT_CODE_DESC"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="VOUCHER_TYPE_CODE"/>','<xsl:value-of select="VOUCHER_TYPE_DESCRIPTION"/>','<xsl:value-of select="DEBIT_CODE"/>','<xsl:value-of select="DEBIT_CODE_TYPE"/>','<xsl:value-of select="CREDIT_CODE"/>','<xsl:value-of select="CREDIT_CODE_TYPE"/>','<xsl:value-of select="DEBIT_CODE_DESC"/>','<xsl:value-of select="CREDIT_CODE_DESC"/>');

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window_onunload();
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="VOUCHER_TYPE_DESCRIPTION"/> </TD>
<TD><xsl:value-of select="DEBIT_CODE_TYPE"/> </TD>
<TD><xsl:value-of select="CREDIT_CODE_TYPE"/> </TD>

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
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
  
<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>
  var lastRowSelected = null;

  function window_cancel() {
  lastRowSelected = null;
  window.returnValue = null;
  return false;
  }

  function setReturnValue(BankCode,BankName,BranchCode,
  BranchName,MICR, Add1, Add2, Add3,Pin,NSDL_Franchise_ratio,CDSL_Franchise_ratio,IFSC,GSTIN)
  {  
  document.all("txtNewMICR").value = MICR ;
  document.all("txtNewBankCode").value = BankCode ;
  document.all("hdnBankCode").value  = BankCode ;
  document.all("txtNewBankName").value  = BankName ;
  document.all("txtNewBranchCode").value = BranchCode
  document.all("hdnBranchCode").value  = BranchCode ;
  document.all("txtNewBranchName").value = BranchName
  document.all("txtIFSC").value = IFSC ;
  document.all("txtGSTINNo").value = GSTIN ;
  document.all("txtAddress1").value = Add1;
  document.all("txtAddress2").value = Add2;
  document.all("txtAddress3").value = Add3;
  document.all("txtNewPin").value = Pin ;
  document.all("txtNSDLFranchiseeRatio").value = NSDL_Franchise_ratio ;
  document.all("txtCDSLFranchiseeRatio").value = CDSL_Franchise_ratio ;
  document.all("cmdAddNew").style.display  = "inline" ;
  document.all("cmdModify").style.display  = "inline" ;
  document.all("cmdDelete").style.display  = "inline" ;

  document.all("cmdSave").style.display  = "none" ;
  document.all("cmdCancel").style.display  = "none" ;
  document.all("cmdUpdate").style.display  = "none" ;

  document.all("txtAddress1").disabled   = true ;
  document.all("txtAddress2").disabled   =true ;
  document.all("txtAddress3").disabled   = true ;
  document.all("txtNewBankCode").disabled   = true ;
  document.all("txtNewBranchCode").disabled   = true ;
  document.all("txtNewBranchName").disabled   = true ;
  document.all("txtNewBankName").disabled   = true ;
  document.all("txtNewPin").disabled   = true ;
  document.all("txtNSDLFranchiseeRatio").disabled   = true ;
  document.all("txtCDSLFranchiseeRatio").disabled   = true ;
  document.all("txtNewMICR").disabled   = true ;
  document.all("txtIFSC").disabled   = true ;



  }
  function window_onunload() {
  //alert(retVal.BankCode+"\n" +retVal.BankName+"\n" +retVal.BranchCode+"\n" +retVal.BranchName+"\n" +retVal.MICR);
  if(lastRowSelected != null)
  window.returnValue = retVal;
  else window.returnValue = null;
  return true;
  }
  function Row_ondblclick()
  {
  window_onunload()
  }


</script>

<font size="1">
<TABLE border="1" width="95%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">
<TH> BRANCH CODE </TH>
<TH> BRANCH NAME </TH>
<!--> BANK CODE </TH-->
<!--TH> BANK NAME</TH-->
<TH> MICR </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BANK_BRANCH_MASTER">
<TR bgcolor="#aabbcc">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="BANK_CODE" />',
'<xsl:value-of select="BANK_NAME" />',
'<xsl:value-of select="BRANCH_CODE" />',
'<xsl:value-of select="BRANCH_NAME" />',
'<xsl:value-of select="MICR" />',
'<xsl:value-of select="ADDRESS1" />',
'<xsl:value-of select="ADDRESS2" />',
'<xsl:value-of select="ADDRESS3" />',
'<xsl:value-of select="PIN" />',
'<xsl:value-of select="NSDL_FRANCHISEE_RATIO" />',
'<xsl:value-of select="CDSL_FRANCHISEE_RATIO" />',
'<xsl:value-of select="IFSC" />',
'<xsl:value-of select="BRANCH_GSTIN" />'
);
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="BANK_CODE" />',
'<xsl:value-of select="BANK_NAME" />',
'<xsl:value-of select="BRANCH_CODE" />',
'<xsl:value-of select="BRANCH_NAME" />',
'<xsl:value-of select="MICR" />',
'<xsl:value-of select="ADDRESS1" />',
'<xsl:value-of select="ADDRESS2" />',
'<xsl:value-of select="ADDRESS3" />',
'<xsl:value-of select="PIN" />',
'<xsl:value-of select="NSDL_FRANCHISEE_RATIO" />',
'<xsl:value-of select="CDSL_FRANCHISEE_RATIO" />',
'<xsl:value-of select="IFSC" />',
'<xsl:value-of select="BRANCH_GSTIN" />'
);
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="BRANCH_CODE" /> </TD>
<TD> <xsl:value-of select="BRANCH_NAME" /> </TD>
<!--TD><xsl:value-of select="BANK_CODE"/>  </TD-->
<!--TD><xsl:value-of select="BANK_NAME"/>  </TD-->
<TD> <xsl:value-of select="MICR" /> </TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
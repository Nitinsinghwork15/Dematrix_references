<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() { 
	lastRowSelected = null;
    window.returnValue = null;	 
    return false;    
} 
function setReturnValue(acctID,branchCode,bnkAcctType,acctNum,clientId,ClientName,ClientName2,ClientName3,add1,add2,add3,pin,micr,brname,
statusDecription ,AcctOpeningDate,AcctClosureDate,lastModified)
{  
	
	document.all("txtStatus").value  = statusDecription;
	document.all("txtAcctOpeningDate").value  =AcctOpeningDate;
	document.all("txtAcctClosingDate").value  =AcctClosureDate;
	document.all("hdnSelectedItem").value  = acctID ;			
	document.all ("lstChrBankAccntType").value = bnkAcctType ;				
	document.all("txtAcctNumber").value = acctNum;		
	document.all("txtBank").value = branchCode ;
	document.all("htxtLastModifiedOn").value = lastModified;		
	//alert(lastModified);
	document.all("txtSaveClientId").value = clientId;			
	document.all("txtFirstHolderName").value = ClientName;
	document.all("txtSecondHolderName").value = ClientName2;
	document.all("txtThirdHolderName").value = ClientName3;
	document.all("txtSaveAdd1").value= add1; 
	document.all("txtSaveAdd2").value=add2;
	document.all("txtSaveAdd3").value=add3 ;
	document.all("txtSaveMICR").value= micr;
	document.all("txtSaveBranch").value= brname;
	document.all("txtSavePIN").value = pin ;
	document.all("pnlSearchButton").style.display = "none";
		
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
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">

<TR>
<TD rowspan="2">SR No </TD>
<TD  rowspan="2">ACCT ID </TD>
<TD  rowspan="2" >CLIENT NAME </TD>
<TD  rowspan="2">CLIENT ID </TD>
<TD colspan="3">CHARGE BANK </TD>
<!--TD  rowspan="2">BANK NAME</TD-->
<TD colspan="3">ACCOUNTS  </TD>
</TR>

<TR>
<TD>A/C NO</TD>
<TD>A/C TYPE</TD>
<TD>BANK NAME</TD>
<TD>STATUS</TD>
<TD>OPENING DATE </TD>
<TD>CLOSURE DATE</TD>

</TR>

</THEAD>
<TBODY>
                    
<xsl:for-each select="NewDataSet/CLIENT_ACCTS">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue("<xsl:value-of select="ACCT_ID" />",
"<xsl:value-of select="CHARGE_BANK_CODE" />",
"<xsl:value-of select="CHARGE_BANK_ACCT_TYPE" />",
"<xsl:value-of select="CHARGE_BANK_ACCT_NO" />",
"<xsl:value-of select="CLIENT_ID" />",
"<xsl:value-of select="FIRST_HOLDER_NAME" />",
"<xsl:value-of select="SECOND_HOLDER_NAME" />",
"<xsl:value-of select="THIRD_HOLDER_NAME" />",
"<xsl:value-of select="ADDRESS1" />",
"<xsl:value-of select="ADDRESS2" />",
"<xsl:value-of select="ADDRESS3" />",
"<xsl:value-of select="PIN" />",
"<xsl:value-of select="MICR" />",
"<xsl:value-of select="BRANCH_NAME" />",
"<xsl:value-of select="STATUS_DESCRTIPTION"/>",
"<xsl:value-of select="CLIENT_ACTIVATION_DATE_TIME"/>",
"<xsl:value-of select="BENEFICIARY_AC_CLOSURE_DATE"/>",
"<xsl:value-of select="LAST_MODIFIED_ON" />");
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";

objModifyButton = getElementById('cmdModify')
if (objModifyButton!=null)
objModifyButton.disabled = false ;

this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue("<xsl:value-of select="ACCT_ID" />",
"<xsl:value-of select="CHARGE_BANK_CODE" />",
"<xsl:value-of select="CHARGE_BANK_ACCT_TYPE" />",
"<xsl:value-of select="CHARGE_BANK_ACCT_NO" />",
"<xsl:value-of select="CLIENT_ID" />",
"<xsl:value-of select="FIRST_HOLDER_NAME" />",
"<xsl:value-of select="SECOND_HOLDER_NAME" />",
"<xsl:value-of select="THIRD_HOLDER_NAME" />",
"<xsl:value-of select="ADDRESS1" />",
"<xsl:value-of select="ADDRESS2" />",
"<xsl:value-of select="ADDRESS3" />",
"<xsl:value-of select="PIN" />",
"<xsl:value-of select="MICR" />",
"<xsl:value-of select="BRANCH_NAME" />",
"<xsl:value-of select="STATUS_DESCRTIPTION"/>",
"<xsl:value-of select="CLIENT_ACTIVATION_DATE_TIME"/>",
"<xsl:value-of select="BENEFICIARY_AC_CLOSURE_DATE"/>",
"<xsl:value-of select="LAST_MODIFIED_ON" />");
gridDoubleClick();
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";

objModifyButton = getElementById('cmdModify')
if (objModifyButton!=null)
objModifyButton.disabled = false ;

this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID" /></TD>
<TD><xsl:value-of select="ACCT_ID"/></TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/></TD>
<TD><xsl:value-of select="CLIENT_ID"/></TD>
<TD><xsl:value-of select="CHARGE_BANK_ACCT_NO"/></TD>
<TD> 
<!--
/*<xsl:choose>
<xsl:when test="ACCT_TYPE[. = 00]">
IND 
</xsl:when>
<xsl:when test="ACCT_TYPE[. = 01]">
COR
</xsl:when>
<xsl:when test="ACCT_TYPE[. = 02]">
CM
</xsl:when>
</xsl:choose>-->
<xsl:value-of select="DESCRIPTION" /> 
</TD>
<!--TD> <xsl:value-of select="ENTRY_ON" /> </TD>
<TD> <xsl:value-of select="ENTRY_BY" /> </TD-->
<!--TD-->
<input type="hidden">
<xsl:attribute name="value"><xsl:value-of select="ACCT_TYPE"/></xsl:attribute>
</input>
<!--/TD-->
</font>
<TD><xsl:value-of select="BRANCH_NAME"/></TD>
<TD><xsl:value-of select="STATUS_DESCRTIPTION"/></TD>
<TD><xsl:value-of select="CLIENT_ACTIVATION_DATE_TIME"/></TD>
<TD><xsl:value-of select="BENEFICIARY_AC_CLOSURE_DATE"/></TD>
<!--TD><xsl:value-of select="BRANCH_CODE"/></TD>
<TD><xsl:value-of select="MICR"/></TD-->
<!--TD><xsl:value-of select="LAST_MODIFIED_ON"/></TD-->
</TR>


</xsl:for-each>

</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
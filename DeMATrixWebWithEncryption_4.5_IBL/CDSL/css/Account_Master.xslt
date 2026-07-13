<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(AccountCode,AccountDesc,AccountNo,GroupCode,GroupDesc,EntryBy,EntryOn,balance,balancedate)
{
		document.all("txtAccountCd").value=AccountCode;
		document.all("txtAccountDesc").value=AccountDesc;
		document.all("txtBankAccountNo").value=AccountNo;
		document.all("txtGroupCd").value=GroupCode;
		document.all("txtGroupDesc").value=GroupDesc;		
		document.all("txtDate").value=balancedate;
		document.all("txtAmt").value=balance;
		document.all("cmdSave").style.display="none";
		document.all("cmdUpdate").style.display="inline";
		document.all("txtAccountCd").readOnly=true;
}
function setReturnValue2(balance)
{
document.all("txtAmt").value=balance;
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> ACCOUNT CODE </TH>
<TH> ACCOUNT DESCRIPTION </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ACCOUNT_MASTER">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="AC_CODE" />','<xsl:value-of select="AC_DESCRIPTION" />','<xsl:value-of select="BANK_AC_NO" />','<xsl:value-of select="GROUP_CODE" />','<xsl:value-of select="GROUP_DESCRIPTION" />','<xsl:value-of select="ENTRY_BY" />','<xsl:value-of select="ENTRY_ON" />','<xsl:value-of select="BALANCE" />','<xsl:value-of select="BALANCE_DATE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="AC_CODE"/> </TD>
<TD><xsl:value-of select="AC_DESCRIPTION"/> </TD>
</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
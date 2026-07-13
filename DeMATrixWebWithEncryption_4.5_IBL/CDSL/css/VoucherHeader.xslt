<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null;
var RlsCount = 0 ;
var RecordCount =0;

function setReturnValue(Voucher_Date,Voucher_No,Voucher_Narration,Status,Voucher_Type_Code,Credit_Amt,Debit_Amt,Entry_Date,Authorised_Date,STATUS_DESC, Entry_by)
{
document.all("hdnEntryBy").value = Entry_by;
document.all("cmdSaveVouchers").style.display ="none";

if(Status != 1001)
{

	//document.all("cmdUpdateVouchers").style.display	="none";

	document.all("cmdUpdateVouchers").style.display	="none";
	//document.all("cmdSaveVouchers").style.display	="none";
	document.all("cmdDeleteVoucher").style.display ="none";
	document.all("cmdRelease").style.display="none";
	document.all("cmdReleaseAll").style.display="none";

}
else
{
	//document.all("cmdUpdateVouchers").style.display="inline";
	document.all("cmdUpdateVouchers").style.display	="inline";
	document.all("cmdDeleteVoucher").style.display ="inline";
	document.all("cmdRelease").style.display="inline";	
	document.all("cmdReleaseAll").style.display="inline";
}

fnTabClick(1);


//document.all("cmdSaveVouchers").style.display ="none";
//document.all("cmdSaveVouchers").disabled=true;	
//document.all("cmdSaveVouchers").style.display	="none";
//document.all("cmdClearDetails").style.display	="none";	
//document.all("cmdNew").style.display	="inline";	

document.all("txtVoucherDate").value = Voucher_Date ;
document.all("txtVoucherNo").value = Voucher_No ;

document.all("txtNarration").value = Voucher_Narration ;
document.all("txtStatus").value = STATUS_DESC;

document.all("cmbVoucherType").value = Voucher_Type_Code;

if(Voucher_Type_Code == 2 || Voucher_Type_Code==3)
{
	document.all("trBankDtls").style.display="inline";
}
else
{
	document.all("trBankDtls").style.display="none";
}
document.all("txtCreditTotal").value = Credit_Amt;
document.all("txtDebitTotal").value  = Debit_Amt;
document.all("txtEntryOn").value  = Entry_Date;
if(Authorised_Date != null)
{
	if(Authorised_Date != "" )
	{
		document.all("txtAuthoOn").value  = Authorised_Date;
	}
}

NavigateCachedVouchers(Voucher_No);
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> Voucher Date </TH>
<TH> Voucher No</TH>
<TH> Voucher Type </TH>
<TH> Credit</TH>
<TH> Debit</TH>
<TH> Status </TH>
<TH> Entry By</TH>
<TH> Entry On</TH>
<TD>
	<input type="checkBox" >
	<xsl:attribute name="id">chkReleaseALL</xsl:attribute>
	<xsl:attribute name="name">chkReleaseALL</xsl:attribute>
	<xsl:attribute name="value">ALL</xsl:attribute>
	<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
	</input>
</TD>

 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/VOUCHERS">
<TR class="XMLgridRow">
<xsl:attribute name="ID">row<xsl:value-of select="Voucher_No"/></xsl:attribute>
<xsl:attribute name="onmouseover">
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="Voucher_Date"/>','<xsl:value-of select="Voucher_No"/>',
'<xsl:value-of select="Voucher_Narration"/>',
'<xsl:value-of select="Status"/>','<xsl:value-of select="Voucher_Type_Code"/>',
'<xsl:value-of select="Credit_Amt"/>','<xsl:value-of select="Debit_Amt"/>',
'<xsl:value-of select="Entry_Date"/>','<xsl:value-of select="Authorised_Date"/>',
'<xsl:value-of select="STATUS_DESC"/>',
'<xsl:value-of select="Entry_By"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="Voucher_Date"/>  </TD>
<TD><xsl:value-of select="Voucher_No"/>  </TD>
<TD><xsl:value-of select="VOUCHER_TYPE_DESCRIPTION"/>  </TD>
<TD> <xsl:value-of select="CREDIT_AMT"/> </TD>
<TD> <xsl:value-of select="DEBIT_AMT"/>   </TD>
<TD><xsl:value-of select="STATUS_DESC"/>  </TD>
<TD><xsl:value-of select="Entry_By"/>  </TD>
<TD><xsl:value-of select="Entry_Date"/>  </TD>
<TD>
	<xsl:if test="(Status ='1001')" > 
		<input type="checkBox" >
		<xsl:attribute name="id">chkRelease</xsl:attribute>
		<xsl:attribute name="name">chkRelease</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="Voucher_No"/></xsl:attribute>
		</input>
	</xsl:if>
</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
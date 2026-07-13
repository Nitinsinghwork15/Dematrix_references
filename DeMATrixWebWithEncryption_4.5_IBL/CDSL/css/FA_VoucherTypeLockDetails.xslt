<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(StartDate, EndDate, VoucherTypeCode, VoucherTypeDesc, LockingStatus)
{
		document.getElementById("lblMessage").innerText="";
		document.all("txtStartDate").value = StartDate;
		document.all("txtEndDate").value = EndDate;
		document.all("lstVoucherType").value = VoucherTypeCode;
		
		
		if(LockingStatus=="LOCKED")
		{
			document.all("cmdUnLock").style.display="inline";
			document.all("cmdLock").style.display="none";
		}
		else
		{
			document.all("cmdUnLock").style.display="none";
			document.all("cmdLock").style.display="inline";
		}
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> START DATE </TH>
<TH> END DATE </TH>
<TH> VOUCHER TYPE CODE </TH>
<TH> STATUS </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/VOUCHER_LOCKING">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="START_DATE" />','<xsl:value-of select="END_DATE" />','<xsl:value-of select="VOUCHER_TYPE_CODE" />','<xsl:value-of select="VOUCHER_TYPE_DESCRIPTION" />','<xsl:value-of select="LOCKING_STATUS" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="START_DATE"/> </TD>
<TD><xsl:value-of select="END_DATE"/> </TD>
<TD><xsl:value-of select="VOUCHER_TYPE"/> </TD>
<TD><xsl:value-of select="LOCKING_STATUS"/> </TD>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>
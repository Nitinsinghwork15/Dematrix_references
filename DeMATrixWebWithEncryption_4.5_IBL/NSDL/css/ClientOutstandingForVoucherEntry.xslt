<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
var lastRowSelected = null; 

function setReturnValue(CLIENT_ID,VOUCHER_NO, AMOUNT, CHEQUE_NO, CHEQUE_DATE, BANK_NAME, FAVOURING,MICR)
{
	if(VOUCHER_NO != null)
	{
		if(VOUCHER_NO != "")
		{
			if(document.all("chkClientId" + CLIENT_ID).checked)
			{
				document.all("txtChequeNo").value=CHEQUE_NO;
				
				if(CHEQUE_DATE == null || CHEQUE_DATE == "")
					document.all("txtChequeDate").value="dd/mm/yyyy";
				else
					document.all("txtChequeDate").value=CHEQUE_DATE;
				document.all("txtFavouring").value=FAVOURING;
				document.all("txtMicr").value=MICR;
				document.all("txtBankName").value=BANK_NAME;
				document.all("txtTotalAmt").value=AMOUNT;
				document.all("hdnVoucherNo").value=VOUCHER_NO;
				
				
				if(CHEQUE_NO == null || CHEQUE_NO == "")
				{
					if(BANK_NAME == null || BANK_NAME == "")
					{
						document.all("optCash").checked = true;
					}
				}
				else
				{
					document.all("optCheque").checked = true;
				}
				EnableDisableControls();
						
			}
			else
			{
				document.all("txtChequeNo").value="";
				document.all("txtChequeDate").value="dd/mm/yyyy";
				document.all("txtFavouring").value="";
				document.all("txtMicr").value="";
				document.all("txtBankName").value="";
				document.all("txtTotalAmt").value="";
				document.all("hdnVoucherNo").value="";
				document.all("optCheque").checked = true;
				EnableDisableControls();
			}
		}
	}
}

</script>

<BODY >
<font size="1">
<table border="1"  id="tblClientOustandings">
		<tr BGCOLOR="SILVER">
		<th class="headtext">
				Select</th>
			<th class="headtext">
				Voucher No</th>
			<th class="headtext">
				Client Id</th>
			<th class="headtext">
				Client Name</th>
			<th class="headtext">
				Outstanding Amt</th>
			<th class="headtext">
				Amount</th>
			
		</tr>						
<xsl:for-each select="NewDataSet/ClientOutstandings">
<tr class="XMLgridRow">
<xsl:attribute name="onclick">
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>

<td> 
	<xsl:choose>
	<xsl:when test="STATUS != '1002'" >
	<input type="checkbox"  name="chkClientIds" >
		<xsl:attribute name="id">chkClientId<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="CLIENT_ID"/></xsl:attribute>
		<xsl:attribute name="onclick"> setReturnValue(
								'<xsl:value-of select="CLIENT_ID"/>',
								'<xsl:value-of select="VOUCHER_NO" />',
								'<xsl:value-of select="AMOUNT" />',
								'<xsl:value-of select="CHEQUE_NO" />',
								'<xsl:value-of select="CHEQUE_DATE" />',
								'<xsl:value-of select="BANK_NAME" />',
								'<xsl:value-of select="FAVOURING" />',
								'<xsl:value-of select="MICR" />'
								);		
		</xsl:attribute>
	</input>
	</xsl:when>
	<xsl:otherwise>
			Released
	</xsl:otherwise>
	</xsl:choose>
	
</td>
<td> <xsl:value-of select="VOUCHER_NO"/> </td>
<td> <xsl:value-of select="CLIENT_ID"/> </td>
<td> <xsl:value-of select="CLIENT_NAME"/> </td>
<td> <xsl:value-of select="OUTSTANDING_AMOUNT"/> </td>
<td>
<xsl:choose>
	<xsl:when test="STATUS != '1002'" >
		<input type="text">
		<xsl:attribute name="name">txtClientId<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
		<xsl:attribute name="id">txtCliId<xsl:value-of select="CLIENT_ID"/> </xsl:attribute>
		<xsl:attribute name="maxLength">15</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="AMOUNT"/></xsl:attribute>
		<xsl:attribute name="onkeypress">eventHandler('AMOUNT');</xsl:attribute>
		</input>
	</xsl:when>
	<xsl:otherwise>
		<xsl:value-of select="AMOUNT"/>
	</xsl:otherwise>
</xsl:choose>


</td>
</tr>
</xsl:for-each>
<tr BGCOLOR="SILVER">
<td></td>
<td></td>
<td></td>
<td>Total</td>
<td><B><xsl:value-of select="format-number(sum(NewDataSet/ClientOutstandings/OUTSTANDING_AMOUNT),'0.00')" /></B></td>
<td><span id="spanTotalAmt"></span></td>
</tr>
</table>
</font>
</BODY>
</xsl:template>

</xsl:stylesheet>

  
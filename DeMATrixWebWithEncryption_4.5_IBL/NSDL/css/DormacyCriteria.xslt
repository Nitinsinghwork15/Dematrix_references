<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(DP_ACCT_CRITERIA,PERIOD_IN_MONTHS,AMOUNT,VALUATION_LIMIT,BANK_ACCT_CRITERIA,BANKAC_TXN_DORMANCY_PERIOD_IN_MONTHS,BANKAC_MIN_BALANCE,ACTIVE_FLAG,DORMANT_BILL_ACTIVATION_MODE)
{
		document.getElementById('lblMessage').innerHTML='';
		if(ACTIVE_FLAG == 'Y')
		{
			document.getElementById('cmdUpdate').disabled = false;  
			document.getElementById('cmdCancel').disabled = false; 
		}
		else
		{
			document.getElementById('cmdUpdate').disabled = true;
			document.getElementById('cmdCancel').disabled = true;
		}	
		if(DP_ACCT_CRITERIA == 'Y')
			{
				document.getElementById("chbDpAccActivity").checked=true;
				document.getElementById('txtNoDpTraMonth').disabled = false;
				document.getElementById('txtHoldingEvalution').disabled = false;
				document.getElementById('txtAccumulatedBillAmount').disabled = false;		
			}
		else
			{
				document.getElementById("chbDpAccActivity").checked=false;	
				document.getElementById("txtNoDpTraMonth").disabled = true;
				document.getElementById('txtHoldingEvalution').disabled = true;
				document.getElementById('txtAccumulatedBillAmount').disabled = true;
			}
		document.getElementById("txtNoDpTraMonth").value=PERIOD_IN_MONTHS;
		document.getElementById("txtHoldingEvalution").value=VALUATION_LIMIT;
		document.getElementById("txtAccumulatedBillAmount").value=AMOUNT;
		
		
		if(BANK_ACCT_CRITERIA == 'Y')
		{
			document.getElementById("chbBankAccActivity").checked=true;
			document.getElementById('txtNoTraMonth').disabled = false;
			document.getElementById('txtBankAccountBalance').disabled = false;
		}
		else
		{
			document.getElementById("chbBankAccActivity").checked=false;
			document.getElementById('txtNoTraMonth').disabled = true;
			document.getElementById('txtBankAccountBalance').disabled = true;
		}
		document.getElementById("txtNoTraMonth").value=BANKAC_TXN_DORMANCY_PERIOD_IN_MONTHS;		
		document.getElementById("txtBankAccountBalance").value=BANKAC_MIN_BALANCE;	

		if(DORMANT_BILL_ACTIVATION_MODE=='ALL_BILLS')
		{
			document.getElementById("optCri_all").checked=true;	
			document.getElementById("optCri_fy").checked=false;	
			document.getElementById("optCri_prev").checked=false;	
      document.getElementById('txtactiveperiod').disabled = true;
		}
		if(DORMANT_BILL_ACTIVATION_MODE=='CURRENT_FY_BILLS')
		{
			document.getElementById("optCri_all").checked=false;	
			document.getElementById("optCri_fy").checked=true;	
			document.getElementById("optCri_prev").checked=false;	
      document.getElementById('txtactiveperiod').disabled = true;
		}
		if(DORMANT_BILL_ACTIVATION_MODE=='PREV_BILLS')
		{
			document.getElementById("optCri_all").checked=false;	
			document.getElementById("optCri_fy").checked=false;	
			document.getElementById("optCri_prev").checked=true;	
      document.getElementById('txtactiveperiod').disabled = false;
		}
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
<TH> DP ACCOUNT CRITERIA </TH>
<TH> PERIOD IN MONTHS </TH>
<TH> HOLDING VALUATION </TH>
<TH> BILL AMOUNT </TH>
<TH> BANK ACCOUNT CRITERIA </TH>
<TH> BANK DORMANCY PERIOD </TH>
<TH> BANK MIN BALANCE</TH>
<TH> IS ACTIVE</TH>
<TH> ENTRY BY</TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DORMANCY_CRITERIA">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="DP_ACCT_CRITERIA" />','<xsl:value-of select="PERIOD_IN_MONTHS" />','<xsl:value-of select="AMOUNT" />','<xsl:value-of select="VALUATION_LIMIT" />','<xsl:value-of select="BANK_ACCT_CRITERIA" />','<xsl:value-of select="BANKAC_TXN_DORMANCY_PERIOD_IN_MONTHS" />','<xsl:value-of select="BANKAC_MIN_BALANCE" />','<xsl:value-of select="ACTIVE_FLAG" />','<xsl:value-of select="DORMANT_BILL_ACTIVATION_MODE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<TD>
  <xsl:choose>
    <xsl:when test="DP_ACCT_CRITERIA = 'Y'">
        <xsl:text>YES</xsl:text>
    </xsl:when>
    <xsl:otherwise>
        <xsl:text>NO</xsl:text>
    </xsl:otherwise>
  </xsl:choose>
</TD>        
<TD><xsl:value-of select="PERIOD_IN_MONTHS"/> </TD>
<TD><xsl:value-of select="VALUATION_LIMIT"/> </TD>
<TD><xsl:value-of select="AMOUNT"/> </TD>
<TD>
  <xsl:choose>
    <xsl:when test="BANK_ACCT_CRITERIA = 'Y'">
        <xsl:text>YES</xsl:text>
    </xsl:when>
    <xsl:otherwise>
        <xsl:text>NO</xsl:text>
    </xsl:otherwise>
  </xsl:choose>
</TD> 
<TD><xsl:value-of select="BANKAC_TXN_DORMANCY_PERIOD_IN_MONTHS"/> </TD>
<TD><xsl:value-of select="BANKAC_MIN_BALANCE"/> </TD>
<TD><xsl:value-of select="ACTIVE_FLAG"/> </TD>
<TD><xsl:value-of select="ENTRY_BY"/> </TD>
</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
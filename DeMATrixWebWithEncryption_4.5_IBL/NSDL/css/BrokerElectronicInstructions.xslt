<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;


function setReturnValue()
{
//document.all("cmdSave").style.display	="none";
//document.all("txtISIN").value = ISIN;

}


</script>
</HEAD>
<font size="1">
<TABLE>
<TR>
<TD>
<B>SUMMARY</B>
</TD>
</TR>
<TR>
<TD>
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" >
	<TD>BATCH NO</TD>
	<TD>DP ID</TD>
	<TD>RECORD COUNT</TD>
	<TD>TOTAL QUANTITY</TD>
	<TD>VERIFICATION FLAG</TD>
	<TD>REMARKS</TD>
</THEAD>
<xsl:attribute name="style"></xsl:attribute>
<xsl:for-each select="NewDataSet/Table2">
		<TR class="XMLgridRow">
				<TD> <xsl:value-of select="BATCH_NO"/></TD>
				<TD> <xsl:value-of select="DP_ID"/></TD>
				<TD> <xsl:value-of select="RECORD_COUNT"/></TD>
				<TD> <xsl:value-of select="TOTAL_QTY"/></TD>
				<TD> <xsl:value-of select="VERIFY_FLAG"/></TD>
				<TD> <xsl:value-of select="REMARKS"/></TD>
		</TR>
	</xsl:for-each>
</TABLE>
</TD>
</TR>
<TR>
<TD>
<B>ERROR DETAILS</B>
</TD>
</TR>
<TR>
<TD>
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" >
	<TD>RECORD TYPE</TD>
	<TD>LINE NO</TD>
	<TD>ERROR</TD>
</THEAD>
<xsl:attribute name="style"></xsl:attribute>
<xsl:for-each select="NewDataSet/Table1">
		<TR class="XMLgridRow">
				<TD> <xsl:value-of select="RECORD_TYPE"/></TD>
				<TD> <xsl:value-of select="LINE_NO"/></TD>
				<TD> <xsl:value-of select="ERROR"/></TD>
		</TR>
	</xsl:for-each>
</TABLE>
</TD>
</TR>
<TR>
<TD>
<B>INSTRUCTION DETAILS</B>
</TD>
</TR>

<TR>
<TD>

<table>
<tr>
<td>
<TABLE BORDER="1" width="100%" id="tblValidRecords">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" >
<TH> ERROR FLAG </TH>
<TH> SLIP NO</TH>
<TH> INST ID </TH>
<TH> TXN TYPE </TH>
<TH> LINE NO</TH>
<TH> CLIENT ID </TH>
<TH> NAME </TH>
<TH> ISIN </TH>
<TH> COMPANY NAME</TH>
<TH> QUANTITY </TH>
<TH> MKT TYPE/ SETTLEMENT</TH>
<TH> TO CLIENT ID </TH>
<TH> TARGET SETTLEMENT</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table">
<script> RecordCount = RecordCount + 1; 	
</script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
	<TD><xsl:value-of select="IS_ERROR"/></TD>
	<TD><xsl:value-of select="SLIP_NO"/></TD>
	<TD><xsl:value-of select="INST_ID"/></TD>
	<TD><xsl:value-of select="TRANSACTION_TYPE"/></TD>
	<TD><xsl:value-of select="LINE_NO"/></TD>
	<TD><xsl:value-of select="CLIENT_ID"/></TD>
	<TD><xsl:value-of select="FIRST_HOLDER_NAME"/></TD>
	<TD><xsl:value-of select="ISIN"/></TD>
	<TD><xsl:value-of select="COMPANY_NAME"/></TD>
	<TD><xsl:value-of select="QTY"/></TD>
	<TD><xsl:value-of select="MKT_TYPE"/> / <xsl:value-of select="SETTLEMENT_NO"/></TD>
	<TD><xsl:value-of select="OTHER_CLIENT_CODE"/></TD>
	<TD><xsl:value-of select="TARGET_SETTLEMENT_NO"/></TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</td>
<td>
<TABLE BORDER="1" width="100%" id="tblErrors" >
<xsl:attribute name="style">display:none</xsl:attribute>
<tr BGCOLOR="SILVER">
<TD colspan="24" ALIGN="CENTER"><b> Errors </b> </TD>
</tr>
<tr BGCOLOR="SILVER">
<TD > <b>REJECTION <BR/> REASON </b> </TD>
<TD > <b>IDENTITY KEY </b> </TD>
<TD > <b>CLIENT ID </b> </TD>
<TD > <b>DPID </b> </TD>
<TD > <b>ISIN </b> </TD>
<TD > <b>QUANTITY </b> </TD>
<TD > <b>SETTLEMENT NUMBER </b> </TD>
<TD > <b>MARKET TYPE </b> </TD>
<TD > <b>REFERENCE NO </b> </TD>
<TD > <b>ErrDescription </b> </TD>
<TD > <b>TO CLIENT ID </b> </TD>
<TD > <b>TO DP ID </b> </TD>
<TD > <b>DP NAME </b> </TD>
<TD > <b>TO DP NAME </b> </TD>
<TD > <b>SOURCE TRADING CODE </b> </TD>
<TD > <b>TO TRADING CODE </b> </TD>
<TD > <b>SOURCE CLIENT NAME </b> </TD>
<TD > <b>TO CLIENT NAME </b> </TD>
<TD > <b>ISIN COMPANY NAME </b> </TD>
<TD > <b>FAMILY BALANCE </b> </TD>
<TD > <b>VERIFIED BY </b> </TD>
<TD > <b>VERIFIED ON </b> </TD>
<TD > <b>AUTHO BY </b> </TD>
<TD > <b>AUTHO ON </b>  </TD>
</tr>
<xsl:for-each select="NewDataSet/Table01">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
	<TD colsapn ="1"> <xsl:value-of select="RejectionReason"/></TD>
	<TD colsapn ="1"><xsl:value-of select="IDENTITY_KEY"/></TD>
	<TD colsapn ="1"><xsl:value-of select="CLIENT_ID"/></TD>
	<TD colsapn ="1"><xsl:value-of select="DPID"/></TD>
	<TD colsapn ="1"><xsl:value-of select="ISIN"/></TD>
	<TD colsapn ="1"><xsl:value-of select="QUANTITY"/></TD>
	<TD colsapn ="1"><xsl:value-of select="SETTLEMENT_NUMBER"/></TD>
	<TD colsapn ="1"><xsl:value-of select="MARKET_TYPE"/></TD>
	<TD colsapn ="1"><xsl:value-of select="REFERENCE_NO"/></TD>
	<TD colsapn ="1"><xsl:value-of select="ErrDescription"/></TD>
	<TD colsapn ="1"><xsl:value-of select="TO_CLIENT_ID"/></TD>
	<TD colsapn ="1"><xsl:value-of select="TO_DP_ID"/></TD>
	<TD colsapn ="1"><xsl:value-of select="DP_NAME"/></TD>
	<TD colsapn ="1"><xsl:value-of select="TO_DP_NAME"/></TD>
	<TD colsapn ="1"><xsl:value-of select="SOURCE_TRADING_CODE"/></TD>
	<TD colsapn ="1"><xsl:value-of select="TO_TRADING_CODE"/></TD>
	<TD colsapn ="1"><xsl:value-of select="SOURCE_CLIENT_NAME"/></TD>
	<TD colsapn ="1"><xsl:value-of select="TO_CLIENT_NAME"/></TD>
	<TD colsapn ="1"><xsl:value-of select="ISIN_COMPANY_NAME"/></TD>
	<TD colsapn ="1"><xsl:value-of select="FAMILY_BALANCE"/></TD>
	<TD colsapn ="1"><xsl:value-of select="VERIFIED_BY"/></TD>
	<TD colsapn ="1"><xsl:value-of select="VERIFIED_ON"/></TD>
	<TD colsapn ="1"><xsl:value-of select="AUTHO_BY"/></TD>
	<TD colsapn ="1"><xsl:value-of select="AUTHO_ON"/></TD>
</font>
</TR>
</xsl:for-each>
</TABLE>
</td>
</tr>
</table>

</TD>
</TR>
<TR>
<TD>
</TD>
</TR>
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
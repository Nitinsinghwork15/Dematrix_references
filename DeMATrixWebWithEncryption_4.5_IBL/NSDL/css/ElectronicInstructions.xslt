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
<TABLE BORDER="1" width="100%" >
<xsl:attribute name="style"></xsl:attribute>

<xsl:for-each select="NewDataSet/ELECTRONIC_INST2">

		<TR class="XMLgridRow">
				<font size="2">
				<TD colsapn ="1" id="TdWarning"> <xsl:value-of select="WARNINGS"/></TD>
			</font>
		</TR>
		
	</xsl:for-each>
	
</TABLE>

<table>
<tr>
<td>




<TABLE BORDER="1" width="100%" id="tblValidRecords">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" >
<TH>REJECTION <BR/> REASON </TH>
<TH> IDENTITY KEY </TH>
<TH> CLIENT ID </TH>
<TH> DPID </TH>
<TH> ISIN </TH>
<TH> QUANTITY </TH>
<TH> SETTLEMENT NUMBER </TH>
<TH> MARKET TYPE </TH>
<TH> REFERENCE NO </TH>
<TH> TO CLIENT ID </TH>
<TH> TO DP ID </TH>
<TH> DP NAME </TH>
<TH> TO DP NAME </TH>
<TH> SOURCE TRADING CODE </TH>
<TH> TO TRADING CODE </TH>
<TH> SOURCE CLIENT NAME </TH>
<TH> TO CLIENT NAME </TH>
<TH> ISIN COMPANY NAME </TH>
<TH> FAMILY BALANCE </TH>
<TH> VERIFIED BY </TH>
<TH> VERIFIED ON </TH>
<TH> AUTHO BY </TH>
<TH> AUTHO ON </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ELECTRONIC_INST">
<script> RecordCount = RecordCount + 1; 
	document.all("tblToggler").style.display="inline";
</script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<font size="2">
	<TD><xsl:value-of select="RejectionReason"/></TD>
	<TD><xsl:value-of select="IDENTITY_KEY"/></TD>
	<TD><xsl:value-of select="CLIENT_ID"/></TD>
	<TD><xsl:value-of select="DPID"/></TD>
	<TD><xsl:value-of select="ISIN"/></TD>
	<TD><xsl:value-of select="QUANTITY"/></TD>
	<TD><xsl:value-of select="SETTLEMENT_NUMBER"/></TD>
	<TD><xsl:value-of select="MARKET_TYPE"/></TD>
	<TD><xsl:value-of select="REFERENCE_NO"/></TD>
	<TD><xsl:value-of select="TO_CLIENT_ID"/></TD>
	<TD><xsl:value-of select="TO_DP_ID"/></TD>
	<TD><xsl:value-of select="DP_NAME"/></TD>
	<TD><xsl:value-of select="TO_DP_NAME"/></TD>
	<TD><xsl:value-of select="SOURCE_TRADING_CODE"/></TD>
	<TD><xsl:value-of select="TO_TRADING_CODE"/></TD>
	<TD><xsl:value-of select="SOURCE_CLIENT_NAME"/></TD>
	<TD><xsl:value-of select="TO_CLIENT_NAME"/></TD>
	<TD><xsl:value-of select="ISIN_COMPANY_NAME"/></TD>
	<TD><xsl:value-of select="FAMILY_BALANCE"/></TD>
	<TD><xsl:value-of select="VERIFIED_BY"/></TD>
	<TD><xsl:value-of select="VERIFIED_ON"/></TD>
	<TD><xsl:value-of select="AUTHO_BY"/></TD>
	<TD><xsl:value-of select="AUTHO_ON"/></TD>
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
<xsl:for-each select="NewDataSet/ELECTRONIC_INST1">
<script> 
	document.all("tblToggler").style.display="inline";
</script>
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
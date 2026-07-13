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
<table>
<tr>
<td>
<TABLE BORDER="1" width="100%" id="tblValidRecords">
<THEAD ALIGN="CENTER" width="100%" BGCOLOR="SILVER" >
<TH > ID</TH>
<TH > CLIENT ID </TH>
<TH > TO CLIENT ID </TH>
<TH > ISIN </TH>
<TH > QUANTITY </TH>
<TH > MKT TYPE </TH>
<TH > TO MKT TYPE </TH>
<TH > SETTL NO. </TH>
<TH > TO SETTL NO. </TH>
<TH > SOURCE<BR/> TRADE CODE </TH>
<TH > TARGET<BR/> TRADE CODE </TH>
<TH > EXECUTION DATE </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ELECTRONIC_INST">
<script>
	RecordCount = RecordCount + 1; 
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
<TD><xsl:value-of select="IDENTITY_KEY"/></TD>
<TD><xsl:value-of select="CLIENT_ID"/></TD>
<TD><xsl:value-of select="TO_CLIENT_ID"/></TD>
<TD><xsl:value-of select="ISIN"/></TD>
<TD><xsl:value-of select="QUANTITY"/></TD>
<TD><xsl:value-of select="MARKET_TYPE"/></TD>
<TD><xsl:value-of select="COUNTER_MARKET_TYPE"/></TD>
<TD><xsl:value-of select="SETTLEMENT_NUMBER"/></TD>
<TD><xsl:value-of select="COUNTER_SETTLEMENT_NO"/></TD>
<TD><xsl:value-of select="SOURCE_TRADING_CODE"/></TD>
<TD><xsl:value-of select="TO_TRADING_CODE"/></TD>
<TD><xsl:value-of select="EXECUTION_DATE"/></TD>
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
<TD colspan="27" ALIGN="CENTER"><b> Errors </b> </TD>
</tr>
<tr BGCOLOR="SILVER">
<TD > <b>SR NO </b> </TD>
<TD > <b>REJECTION REASON </b> </TD>
<TD > <b>CLIENT ID </b> </TD>
<TD > <b>ISIN </b> </TD>
<TD > <b>QUANTITY </b> </TD>
<TD > <b>SETTLEMENT NUMBER </b> </TD>
<TD > <b>TO SETTLEMENT NUMBER </b> </TD>
<TD > <b>MARKET TYPE </b> </TD>
<TD > <b>TO MARKET TYPE </b> </TD>
<TD > <b>TO CLIENT ID </b> </TD>
<TD > <b>SOURCE TRADING CODE </b> </TD>
<TD > <b>TARGET TRADING CODE </b> </TD>
<TD > <b>EXECUTION DATE </b> </TD>
</tr>
<xsl:for-each select="NewDataSet/ELECTRONIC_INST1">
<script>
	RecordCount = RecordCount + 1; 
	document.all("tblToggler").style.display="inline";
</script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<font size="2">
	<TD colsapn ="1"><xsl:value-of select="IDENTITY_KEY"/></TD>
	<TD colsapn ="1"><xsl:value-of select="ErrDescription"/></TD>
	<TD colsapn ="1"><xsl:value-of select="CLIENT_ID"/></TD>
	<TD colsapn ="1"><xsl:value-of select="ISIN"/></TD>
	<TD colsapn ="1"><xsl:value-of select="QUANTITY"/></TD>
	<TD colsapn ="1"><xsl:value-of select="SETTLEMENT_NUMBER"/></TD>
	<TD colsapn ="1"><xsl:value-of select="COUNTER_SETTLEMENT_NO"/></TD>
	<TD colsapn ="1"><xsl:value-of select="MARKET_TYPE"/></TD>
	<TD colsapn ="1"><xsl:value-of select="COUNTER_MARKET_TYPE"/></TD>
	<TD colsapn ="1"><xsl:value-of select="TO_CLIENT_ID"/></TD>
	<TD colsapn ="1"><xsl:value-of select="SOURCE_TRADING_CODE"/></TD>
	<TD colsapn ="1"><xsl:value-of select="TO_TRADING_CODE"/></TD>
	<TD colsapn ="1"><xsl:value-of select="EXECUTION_DATE"/></TD>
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
	document.all("cmdImport").Disabled = true;
	document.all("cmdReject").Disabled = true;
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>  
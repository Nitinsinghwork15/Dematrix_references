<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<head>
<script>
var lastRowSelected = null; 
var User_ID="";
var RecordCount =0;

function setReturnValue(LOAN_REQUEST_NO,BO_STATUS,ENTRY_BY)
{
	document.all("hdnLadsId").value=LOAN_REQUEST_NO;
	document.all("hdnStatus").value=BO_STATUS;
}

</script>
</head>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH width="4%"> 
<input type="checkBox" >
<xsl:attribute name="id">chkSynchAll</xsl:attribute>
<xsl:attribute name="name">chkSynchAll</xsl:attribute>
<xsl:attribute name="onclick">chkSynchAll_Onclick(this.checked);</xsl:attribute>
<xsl:attribute name="value">chkSynchAll</xsl:attribute>
</input>
 </TH>
<TH width="5%"> LADS Batch No </TH>
<TH width="5%"> Dematrix Batch no </TH>
<TH width="7%"> LADS Req No </TH>
<TH width="4%"> Req Sr No </TH>
<TH width="7%"> LADS Acct ID </TH>
<TH width="13%"> LADS Acct Name </TH>
<TH width="5%"> Pledge No </TH>
<TH width="5%"> Inst ID (Dematrix) </TH>
<TH width="7%"> LADS Status </TH>
<TH width="8%"> Valuation </TH>
<TH width="7%"> ISIN </TH>
<TH width="10%"> Execution Date </TH>
<TH width="13%"> Dematrix Status </TH>
</THEAD>
<TBODY>

<xsl:for-each select="NewDataSet/LADS_REQUSET_SYNC">
<script> RecordCount = RecordCount + 1; </script>
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="Request_No "/>',
'<xsl:value-of select="Status "/>');
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD>
<xsl:if test="(Status !='Synchronized')">
<input type="checkBox" >
<xsl:attribute name="id">chkSynch<xsl:value-of select="Request_No" /><xsl:value-of select="Request_Sr_no" /></xsl:attribute>
<xsl:attribute name="name">chkSynch</xsl:attribute>
<xsl:attribute name="onclick">chkSynchOnRow_Onclick('<xsl:value-of select="Request_No" />|<xsl:value-of select="Request_Sr_no" />',this.checked);</xsl:attribute>
<xsl:attribute name="value"><xsl:value-of select="Request_No" />|<xsl:value-of select="Request_Sr_no" /></xsl:attribute>
</input>
</xsl:if>
</TD>
<TD><xsl:value-of select="Batch_no" /></TD>
<TD><xsl:value-of select="Dematrix_Batch_no" /></TD>
<TD><xsl:value-of select="Request_No" /></TD>
<TD><xsl:value-of select="Request_Sr_no" /></TD>
<TD><xsl:value-of select="LADS_Acct_ID" /></TD>
<TD><xsl:value-of select="Acct_Name" /></TD>
<TD><xsl:value-of select="Pledge_No" /></TD>
<TD><xsl:value-of select="Inst_ID" /></TD>
<TD><xsl:value-of select="Status" /></TD>
<TD><xsl:value-of select="Valuation" /></TD>
<TD><xsl:value-of select="ISIN" /></TD>
<TD>
<xsl:call-template name="format-date">
<xsl:with-param name="date" select="Execution_Date" />
<xsl:with-param name="format" select="1" />
</xsl:call-template>
<!--<xsl:value-of select="Execution_Date" />-->
</TD>
<TD><xsl:value-of select="Dematrix_Status" /></TD>
</font>
</TR>
</xsl:for-each>

</TBODY>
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
<xsl:template name="format-date">
		<xsl:param name="date" />
		<xsl:param name="format" />
		<xsl:variable name="year" select="substring-before($date, '-')" />
		<xsl:variable name="month" select="substring-before(substring-after($date, '-'), '-')" />
		<xsl:variable name="day" select="substring-before(substring-after(substring-after($date, '-'), '-'), 'T')" />
		<xsl:variable name="time" select="substring(substring-after($date, 'T'),1, 5)" />
		<xsl:if test="$format = 0">
<xsl:value-of select="$day" />-<xsl:value-of select="$month" />-<xsl:value-of select="$year" />&#160;<xsl:value-of select="$time" />
</xsl:if>
		<xsl:if test="$format = 1">
<xsl:value-of select="$day" />-<xsl:value-of select="$month" />-<xsl:value-of select="$year" />
</xsl:if>
	</xsl:template>
</xsl:stylesheet>


  
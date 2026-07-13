<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
 xmlns:ms="urn:schemas-microsoft-com:xslt" version="1.0">
<xsl:template match="/">
<HEAD>
<SCRIPT>
var RecordCount =0;
//var retVal = new Object();
var lastRowSelected = null; 
</SCRIPT>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>

<TH>Notice No.</TH>
<TH>Client </TH>
<TH>Notice Type</TH>
<TH>Notice Date <br/>Due Date</TH>
<TH>Notice Amt<br/>Current Outstanding<br/>Amt Paid After Notice</TH>
<TH>Remarks</TH>


<TH align="center"><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" />  </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/PRC_OS_GetNoticeDetails">
<script> RecordCount = RecordCount + 1;
//alert(RecordCount);
 </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/></TD>
<TD><xsl:value-of select="Notice_no"/> </TD>
<TD><xsl:value-of select="ClientId"/> : <xsl:value-of select="ClientName"/> </TD>
<TD><xsl:value-of select="NoticeDescription"/> </TD>
<TD><xsl:value-of select="NoticeDate"/> <br/><xsl:value-of select="DueDate"/> </TD>
<TD align="right"><xsl:value-of select="NOTICE_AMOUNT"/><BR/><xsl:value-of select="OutstandingAmt"/> <BR/> <xsl:value-of select="AmtPaid"/> </TD>
<TD><xsl:value-of select="Remarks"/> 
	<xsl:choose>
	<xsl:when test="action_taken_flag[. = 'C']" >	
	
	Closed by: <xsl:value-of select="ACTION_TAKEN_BY"/> on: <xsl:value-of select="ACTION_TAKEN_ON"/> Reason:  <xsl:value-of select="CANCELATION_REASON"/> 
	</xsl:when>
	</xsl:choose>
</TD>

<TD align="center">
<xsl:choose>
	<xsl:when test="OutstandingStatus[. = 'F']"  >
	Fully Paid
	</xsl:when>	
	<xsl:when test="action_taken_flag[. = 'P']" >
	Processed
	</xsl:when>
	<xsl:when test="action_taken_flag[. = 'C']" >	
	Closed
	</xsl:when>
	<xsl:otherwise>
			<INPUT TYPE="checkbox" ID="chkNotice" Name="chkNotice" >
		<xsl:attribute name="VALUE"><xsl:value-of select="Notice_no" /></xsl:attribute>
		</INPUT>
	</xsl:otherwise>
	</xsl:choose>
	</TD>	
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
	document.all("ResultSpan").style.display="inline";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>
  
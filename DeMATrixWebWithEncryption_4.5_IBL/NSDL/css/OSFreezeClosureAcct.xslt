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

<TH>Client ID</TH>
<TH>Client Name</TH>
<TH>Notice Amt<br/>Current Outstanding</TH>
<TH>Notice Date</TH>
<TH>Notice Type</TH>
<TH>Due Date</TH>
<TH>Remarks</TH>
<TH>Amt Paid After Notice</TH>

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
<TD><xsl:value-of select="ClientId"/> </TD>
<TD><xsl:value-of select="ClientName"/> </TD>
<TD align="RIGHT"><xsl:value-of select="NOTICE_AMOUNT"/><BR/><xsl:value-of select="OutstandingAmt"/> </TD>
<TD><xsl:value-of select="NoticeDate"/> </TD>
<TD><xsl:value-of select="NoticeDescription"/> </TD>
<TD><xsl:value-of select="DueDate"/> </TD>
<TD><xsl:value-of select="Remarks"/>
<xsl:choose>
	<xsl:when test="action_taken_flag[. = 'P']" >
	Action Taken by: <xsl:value-of select="ACTION_TAKEN_BY"/> on: <xsl:value-of select="ACTION_TAKEN_ON"/>
	<BR/>Inst ID:<xsl:value-of select="FREEZE_INST_ID"/> 
	</xsl:when>	
	</xsl:choose>
 </TD>
<TD align="RIGHT"><xsl:value-of select="AmtPaid"/> </TD>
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
  
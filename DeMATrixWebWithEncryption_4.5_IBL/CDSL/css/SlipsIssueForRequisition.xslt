<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
 xmlns:ms="urn:schemas-microsoft-com:xslt" version="1.0">
<xsl:template match="/">
<HEAD>
<SCRIPT>
function setReturnValue(InstCode,REJ_REASON_CODE)
{
	if (InstCode == 0 || InstCode == null )
		document.all("hdnInstCode").value="";
	else
		document.all("hdnInstCode").value=InstCode;
	var rej_reason=document.all("TxtRejCode").value; 	
	if  (REJ_REASON_CODE == 0 || REJ_REASON_CODE == null ) 
		document.all("TxtRejCode").value=="";
	else
		document.all("TxtRejCode").value=REJ_REASON_CODE;
	
}
var RecordCount =0;
//var retVal = new Object();
var lastRowSelected = null; 
</SCRIPT>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<TR ALIGN="CENTER" BGCOLOR="SILVER">
<TH rowspan="2">ID</TH>
<TH rowspan="2">BRANCH</TH>
<TH rowspan="2">CLIENT ID</TH>
<TH rowspan="2">NAME</TH>
<TH colspan="3">REQUISITION</TH>
<TH colspan="3">BOOK</TH>
<TH rowspan="2">ISSUED ON</TH>
<TH rowspan="2">REJECTED ON</TH>
<TH rowspan="2">STATUS</TH>
<TH rowspan="2" align="center"><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" />  </TH>
</TR>
<TR ALIGN="CENTER" BGCOLOR="SILVER">
<TH>NO</TH>
<TH>DATE</TH>
<th>INWARD NO</th>
<TH>TYPE </TH>
<TH>COUNT </TH>
<TH>SIZE</TH>
</TR>
<TBODY>
<xsl:for-each select="NewDataSet/SLIPS_DETAILS_REQUISITION">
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
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/></TD>
<TD><xsl:value-of select="BRANCH"/> </TD>
<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="CLIENT_NAME"/> </TD>
<TD><xsl:value-of select="REQUEST_NO"/> </TD>
<TD><xsl:value-of select="REQUISITION_DATE"/> </TD>
<TD><xsl:value-of select="THIRD_PARTY_INWARD_ID"/> </TD>
<TD><xsl:value-of select="INST_CODE"/> </TD>
<TD><xsl:value-of select="NO_OF_BOOKS"/> </TD>
<TD><xsl:value-of select="BOOK_SIZE"/> </TD>
<TD><xsl:value-of select="ISSUED_ON"/> </TD>
<TD><xsl:value-of select="REJECTED_ON"/> </TD>
<TD>
<xsl:choose>	
	<xsl:when test="STATUS_CODE[. = 'R']">	
		<xsl:value-of select="STATUS"/>	<BR/>
		<xsl:value-of select="REJ_REASON_DESCRIPTION"/>
	</xsl:when>
	<xsl:otherwise>
		<xsl:value-of select="STATUS"/>
	</xsl:otherwise>
</xsl:choose>
 </TD>
<TD align="center"><xsl:choose>	
	<xsl:when test="STATUS_CODE[. = 'W']">
		<INPUT TYPE="checkbox" ID="chkIssueSlip" Name="chkIssueSlip" >
		<xsl:attribute name="VALUE"><xsl:value-of select="REQUEST_NO" /></xsl:attribute>
		</INPUT>
	</xsl:when>
	
	<xsl:otherwise>
		<xsl:value-of select="SLIP_SERIES"/> <xsl:value-of select="FROM_SLIP_NO"/> - <xsl:value-of select="TO_SLIP_NO"/> 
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
  
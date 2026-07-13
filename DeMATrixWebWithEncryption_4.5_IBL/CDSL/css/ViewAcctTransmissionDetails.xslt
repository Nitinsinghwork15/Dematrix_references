<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var drn="";
var User_ID="";
var RlsCount = 0 ;
var Mode = "" ;
					
function setReturnValue(TransmissionNo,SlipSeries,SlipNo,InstType,BoStatus)
{
	document.all("cmdView").disabled=false;
	
	if(BoStatus == 1001)
	{
	document.all("cmdModify").disabled=false;
	}
	else
	{
	document.all("cmdModify").disabled=true;
	}
	if(InstType == "Inter Depository")
	{
		InstType="D";
	}
	if(InstType == "Account Transfer")
	{
		InstType="E";
	}
	document.all("hdnInstId").value=InstType;
	document.all("hdnSlipSeries").value=SlipSeries;
	document.all("hdnSlipNo").value=SlipNo;
	document.all("hdnTransmissionNo").value=TransmissionNo;
}
					


</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>SR NO</TH> 
	<TH>CLIENT ID</TH> 
	<TH>TYPE</TH>   
	<TH>SLIP SERIES</TH> 
	<TH>SLIP NO</TH>   
	<TH>INST CODE</TH>
	<TH>TARGET DP</TH>
	<TH>TARGET DP ID</TH>
	<TH>TARGET CLIENT ID</TH>
	<TH>ENTRY BY</TH>
	<TH>TRANSMISSION DATE</TH>
	<TH>ENTRY ON</TH>
	<TH>BO STATUS</TH>
	
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/TRANS_INSTRUCTIONS">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="TRAN_SR_NO"/>','<xsl:value-of select="SLIP_SERIES"/>',
'<xsl:value-of select="SLIP_NO"/>',
'<xsl:value-of select="INST_CODE"/>','<xsl:value-of select="BO_STATUS"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">

	<TD><xsl:value-of select="TRAN_SR_NO"/> </TD>
	<TD><xsl:value-of select="CLIENT_ID"/> </TD>
	<TD><xsl:value-of select="TRANS_TYPE"/> </TD>
	<TD><xsl:value-of select="SLIP_SERIES"/></TD>
	<TD><xsl:value-of select="SLIP_NO"/></TD>
	<TD><xsl:value-of select="INST_CODE"/></TD>
	<TD><xsl:value-of select="TARGET_DEPOSITORY"/></TD>
	<TD><xsl:value-of select="TARGET_DP_ID"/></TD>
	<TD><xsl:value-of select="TARGET_CLIENT_ID"/></TD>
	<TD><xsl:value-of select="ENTRY_BY"/></TD>
	<TD><xsl:value-of select="TRANSMISSION_DATE"/></TD>
	<TD><xsl:value-of select="ENTRY_ON"/></TD>
	<TD><xsl:choose>
<xsl:when test="BO_STATUS[. = 1000]">
REGISTERED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1001]">
CAPTURED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1002]">
RELEASED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1003]">
CANCELLED AT BO
</xsl:when>

<xsl:when test="BO_STATUS[. = 1004]">
EXPORTED TO DPM
</xsl:when>

<xsl:when test="BO_STATUS[. = 1006]">
REJECTED BY DPM IMPORT
</xsl:when>

<xsl:when test="BO_STATUS[. = 1007]">
CAPTURED AT DPM
</xsl:when>

<xsl:when test="BO_STATUS[. = 1008]">
MODIFIED
</xsl:when>
<xsl:when test="BO_STATUS[. = 1009]">
MODIFICATION RELEASED
</xsl:when>

<xsl:when test="BO_STATUS[. = 1010]">
MODIFICATION EXPORTED
</xsl:when>

<xsl:when test="BO_STATUS[. = 1013]">
REJECTED AT BO 
</xsl:when>

<xsl:when test="BO_STATUS[. = 1011]">
PENDING FOR DOUBLE AUTHORISATION 
</xsl:when>


</xsl:choose></TD>
	
	
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  
<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
	var retVal = new Object();
	var lastRowSelected = null;

	function window_cancel() {
	lastRowSelected = null;
	window.returnValue =  null;
	return false;
	}
	function setReturnValue(BENEFICIARY_REQUEST_ID,AcctID,ClientId,TClientId,OtherDPCliCd,InstType, EODStatus, Status,ErrorCode,PAN,PanExmptFlg,LastModified)
	{

	//	alert('setReturnValue');

	retVal.LastModified = LastModified;
	document.all("htxtSelectedItem").value  = BENEFICIARY_REQUEST_ID ;

	document.all("hdnClientId").value  = ClientId ;

	<!--document.all("hdnClientName").value  = ClientId ;-->
	document.all ("htxtLastModifiedOn").value = LastModified;
	document.all("hdnBoStatus").value = Status;
	retVal.AcctId = AcctID;
	
	var	objModifyButton = document.getElementById('cmdModify');
	try
	{
	if (objModifyButton != null)
	{

	if (Status == 1002  || Status == 1013 || Status == 1004 || Status == 1010 || Status == 1009)
	objModifyButton.disabled = true ;
	else
	objModifyButton.disabled = false;
	}
	
	if(ClientId.length !=0)
	{
	document.getElementById('cmdViewreport').style.display = "inline";
	}
	else
	{
	document.getElementById('cmdViewreport').style.display = "none";
	}

	}
	catch(e)
	{
	}
	}
	function window_onunload() {
	if(lastRowSelected != null)
	window.returnValue = retVal;
	else window.returnValue = null;
	return true;
	}
	function Row_ondblclick()
	{
	window_onunload()
	}
</script>
</HEAD>

<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> BENEF REQ ID </TH>
  <TH> ACCT ID </TH>
  <TH> SOURCE DP ID </TH>
<TH> SOURCE CLIENT ID </TH>
<TH>TARGET DP ID</TH>
<TH>TARGER CLIENT ID</TH>
<TH>OTHER DP CLIENT CODE</TH>
<TH>INSTRUCTION TYPE</TH>
<TH>EOD STATUS</TH>
<TH> STATUS CODE</TH>
 <TH> ERROR CODE </TH> 
<TH> PAN </TH>
<TH> PAN EXEMPT FLAG</TH>
<TH>ENTRY BY / ON</TH>
<TH>AUTHO BY / ON</TH>
<TH>LAST MODIFY BY / ON</TH>
</THEAD>
<TBODY>
                    
<xsl:for-each select="NewDataSet/BeneficiaryDetails">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
	setReturnValue(
	'<xsl:value-of select="BENEFICIARY_REQUEST_ID" />',
	'<xsl:value-of select="ACCT_ID" />',
'<xsl:value-of select="SOURCE_CLIENT_ID" />',
  '<xsl:value-of select="TARGET_CLIENT_ID" />',
  '<xsl:value-of select="OTHER_DP_CLIENT_CODE" />',
  '<xsl:value-of select="INSTRUCTION_TYPE" />',
  '<xsl:value-of select="EOD_STATUS" />',
'<xsl:value-of select="STATUS_CODE" />',
 '<xsl:value-of select="ERROR_CODE" />', 
'<xsl:value-of select="PAN" />',
'<xsl:value-of select="PAN_EXEMPTION_FLAG" />',
	'<xsl:value-of select="LAST_MODIFIED_ON" />'
	);
	if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";


	this.className="XMLgridRow_selected";
	lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="BENEFICIARY_REQUEST_ID" />',
	'<xsl:value-of select="ACCT_ID" />',
	'<xsl:value-of select="SOURCE_CLIENT_ID" />',
  '<xsl:value-of select="TARGET_CLIENT_ID" />',
  '<xsl:value-of select="OTHER_DP_CLIENT_CODE" />',
  '<xsl:value-of select="INSTRUCTION_TYPE" />',
  '<xsl:value-of select="EOD_STATUS" />',
  '<xsl:value-of select="STATUS_CODE" />',
  '<xsl:value-of select="REJ_REASON_CODE" />',
   '<xsl:value-of select="ERROR_CODE" />', 
  '<xsl:value-of select="PAN" />',
  '<xsl:value-of select="PAN_EXEMPTION_FLAG" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />'
	);
	if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
	/*
	objModifyButton = getElementById('cmdModify')
	if (objModifyButton!=null)
	objModifyButton.disabled = false ;
	*/

	this.className="XMLgridRow_selected";
	lastRowSelected = this;
	window.close();
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="BENEFICIARY_REQUEST_ID" /> </TD>
<TD> <xsl:value-of select="ACCT_ID" /> </TD>
<TD><xsl:value-of select="SOURCE_DP_ID" /></TD>
<TD><xsl:value-of select="SOURCE_CLIENT_ID" /></TD>
<TD><xsl:value-of select="TARGET_DP_ID" /></TD>
<TD><xsl:value-of select="TARGET_CLIENT_ID" /></TD>
<TD><xsl:value-of select="OTHER_DP_CLIENT_CODE" /></TD>
<TD><xsl:value-of select="INSTRUCTION_TYPE" /></TD>
<TD><xsl:value-of select="EOD_STATUS" /></TD>
<TD> 
<xsl:choose>
<xsl:when test="STATUS_CODE[. = 1000]">
REGISTERED AT BO
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1001]">
CAPTURED AT BO
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1002]">
RELEASED AT BO
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1003]">
CANCELLED AT BO
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1004]">
EXPORTED TO DPM
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1005]">
EXPORTED TO HO
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1006]">
REJECTED BY DPM IMPORT
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1007]">
CAPTURED AT DPM
</xsl:when>
<xsl:when test="STATUS_CODE[. = 1008]">
MODIFIED
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1009]">
MODIFICATION RELEASED
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1010]">
MODIFIED AND EXPORTED TO DPM 
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1013]">
REJECTED AT BO / <xsl:value-of select="REJ_REASON_CODE" /> 
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1011]">
 PENDING FOR DOUBLE AUTHORISATION 
</xsl:when>

</xsl:choose>
</TD>
 <TD> <xsl:value-of select="ERROR_CODE" /> </TD> 
<TD> <xsl:value-of select="PAN" /> </TD>
<TD> <xsl:value-of select="PAN_EXEMPTION_FLAG" /> </TD>
<TD> <xsl:value-of select="ENTRY_BY" /> &#160;  <xsl:value-of select="ENTRY_ON" /> </TD>
<TD> <xsl:value-of select="AUTHORISED_BY" /> &#160; <xsl:value-of select="AUTHORISED_ON" /> </TD>
<TD><xsl:value-of select="LAST_MODIFIED_BY" /> &#160; <xsl:value-of select="LAST_MODIFIED_ON" /></TD>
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

  
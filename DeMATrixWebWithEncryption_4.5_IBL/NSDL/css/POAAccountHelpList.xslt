<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var CurrUserId = "";
function window_cancel() {
	lastRowSelected = null;
    window.returnValue =  null;	
    return false;    
}
function setReturnValue(AcctID,ClientId,ClientName,LastModified,Status,EntryBy, EntryOn, AuthorisedBy, 
AuthorisedOn)
{ 
//	alert('setReturnValue');	
	document.all("hdnEntryBy").value = EntryBy;
	
	//alert("BILL_RATE_CODE: "+BILL_RATE_CODE);
	
	document.all("hdnClientId").value = ClientId;
	document.all("hdnClientName").value = ClientName;
	//alert("hdnAcctType : "+document.all("hdnAcctType").value );
		
	retVal.AcctId = AcctID;	
	
	//retVal.Acct_Type = AcctType;
	retVal.LastModified = LastModified;
	document.all("htxtSelectedItem").value  = AcctID ;
	//document.all ("htxtAcctType").value = AcctType ;
	document.all ("htxtLastModifiedOn").value = LastModified;
	//alert("Status: "+Status);
	document.all ("hdnBoStatus").value =Status;
	//alert("hdnBoStatus: "+document.all ("hdnBoStatus").value);
	var	objModifyButton = document.getElementById('cmdModify');
	
	if (objModifyButton != null)
	{
		if (Status == 1002 || Status == 1003 || Status == 1010 || Status == 1009) 
			objModifyButton.disabled = true ;
		else
			objModifyButton.disabled = false; 
	}
	document.getElementById('cmdViewreport').style.display = "none";
	//if(ClientId.length !=0)
	//{
		
		//document.getElementById('cmdViewreport').style.display = "inline";
		//document.getElementById('cmdViewreport').disabled = false;
	//}
	//else
	//{
		
		//document.getElementById('cmdViewreport').style.display = "none";
		//document.getElementById('cmdViewreport').disabled = true;
	//}
	CurrUserId = document.all("hdnCurrentUserId").value;
	if(Status == 1001 || Status == 1006 )
	{
		if(EntryBy == CurrUserId )
		{
			document.all("cmdAuthorise").disabled = true;
		}
		else
		{
		   document.all("cmdAuthorise").disabled = false;
		}
	}		
	if(Status == 1011)
	{
		if((AuthorisedBy == CurrUserId) || (EntryBy == CurrUserId))
		{
			document.all("cmdAuthorise").disabled = true;
		}
		else
		{
		    document.all("cmdAuthorise").disabled = false;
		}
	}
		
	
}
function window_onunload() {
//alert(retVal.BankCode+"\n" +retVal.BankName+"\n" +retVal.BranchCode+"\n" +retVal.BranchName+"\n" +retVal.MICR); 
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
<TH> RELEASE </TH>
<TH> ID </TH>
<TH> ACCT ID </TH>
<TH> POA NAME </TH>
<TH> POA ID </TH>
<TH> STATUS CODE </TH>
<TH>ENTRY BY / ON </TH>
<TH>AUTHORISED BY / ON </TH>
</THEAD>
<TBODY>
                    
<xsl:for-each select="NewDataSet/POADetails">
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">

setReturnValue(
'<xsl:value-of select="ACCT_ID" />',
'<xsl:value-of select="POA_ID" />',
'<xsl:value-of select="POA_NAME" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="STATUS_CODE" />',
'<xsl:value-of select="ENTRY_BY" />',
'<xsl:value-of select="ENTRY_ON" />',
'<xsl:value-of select="AUTHORISED_BY" />',
'<xsl:value-of select="AUTHORISED_ON" />'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";

this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>
<xsl:attribute name="ondblclick">

setReturnValue(
'<xsl:value-of select="ACCT_ID" />',
'<xsl:value-of select="POA_ID" />',
'<xsl:value-of select="POA_NAME" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="STATUS_CODE" />',
'<xsl:value-of select="ENTRY_BY" />',
'<xsl:value-of select="ENTRY_ON" />',
'<xsl:value-of select="AUTHORISED_BY" />',
'<xsl:value-of select="AUTHORISED_ON" />'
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

<TD>
<!-- 
<xsl:if test="STATUS_CODE[. = 1001 -o . = 1008 -o .= 1006 ]" >
-->
<xsl:if test="(not(ENTRY_BY = CURRENT_USER) and not(AUTHORISED_BY = CURRENT_USER))  and (STATUS_CODE = 1001 or STATUS_CODE = 1006 or STATUS_CODE = 1008 or STATUS_CODE = 1011)" >
<input type="checkBox" >
<xsl:attribute name="id">chkStatus<xsl:value-of select="ACCT_ID" /></xsl:attribute>
<xsl:attribute name="name">chkStatus</xsl:attribute>
<xsl:attribute name="value"><xsl:value-of select="ACCT_ID" /></xsl:attribute>
</input>
</xsl:if>

<!--

<xsl:if test="STATUS_CODE[. = 1008 ]"   >
<input type="checkBox" >
<xsl:attribute name="id">chkStatus</xsl:attribute>
<xsl:attribute name="name">chkStatus</xsl:attribute>
<xsl:attribute name="value"><xsl:value-of select="ACCT_ID" /></xsl:attribute>
</input>
</xsl:if>
-->
<!--
STATE_REGISTERED_AT_BO	= 1000; 
STATE_CAPTURED_AT_BO	= 1001; 
STATE_RELEASED_AT_BO	= 1002;				
CANCELLED_AT_BO			= 1003;
EXPORTED_TO_DPM			= 1004;
EXPORTED_TO_HO			= 1005;
REJECTED_BY_DPM_IMPORT	= 1006;
CAPTURED_AT_DPM			= 1007;
MODIFIED				= 1008;	
MODIFICATION_RELEASED   = 1009 ; 						
-->


</TD>

<TD><xsl:value-of select="ID" /> </TD>
<TD> <xsl:value-of select="ACCT_ID" /> </TD>
<TD> <xsl:value-of select="POA_NAME" /> </TD>
<TD> <xsl:value-of select="POA_ID" /> </TD>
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
REJECTED AT BO 
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1011]">
 PENDING FOR DOUBLE AUTHORISATION 
</xsl:when>

</xsl:choose>
</TD>

<TD> <xsl:value-of select="ENTRY_BY" /> <BR>
	 <xsl:value-of select="ENTRY_ON" /> </BR> </TD>
<TD> <xsl:value-of select="AUTHORISED_BY" /> <BR>
	 <xsl:value-of select="AUTHORISED_ON" /> </BR> </TD>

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

  
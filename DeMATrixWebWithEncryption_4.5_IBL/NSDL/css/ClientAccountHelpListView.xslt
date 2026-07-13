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
function setReturnValue(AcctID,ClientId,ClientName,AcctType,LastModified,Status,Benf_Status)
{ 
	//alert(Benf_Status); 
	retVal.AcctId = AcctID;	
	retVal.Acct_Type = AcctType;
	retVal.LastModified = LastModified;
	document.all("htxtSelectedItem").value  = AcctID ;
	document.all ("htxtAcctType").value = AcctType ;
	document.all("hdnClientId").value  = ClientId ;
	document.all("hdnClientName").value  = ClientName ;
	document.all ("htxtLastModifiedOn").value = LastModified;
	//alert("Status: "+Status);
	document.all("hdnBoStatus").value = Status;
	//alert("hdnBoStatus: "+document.all("hdnBoStatus").value);
	var	objModifyButton = document.getElementById('cmdModify');
	try
	{
		if (objModifyButton != null)
		{
		
			if (Status == 1002  || Status == 1013 || Status == 1004 || Status == 1010 || Status == 1009 )
				objModifyButton.disabled = true ;
			else
				objModifyButton.disabled = false; 
		}
		if(Benf_Status==5 || Benf_Status==10 || Benf_Status==4)
			objModifyButton.disabled = true ;
			
	if(ClientId.length !=0)
	{
		
		document.getElementById('cmdViewreport').style.display = "inline";
		//document.getElementById('cmdViewreport').disabled = false;
	}
	else
	{	
		document.getElementById('cmdViewreport').style.display = "none";
		//document.getElementById('cmdViewreport').disabled = true;
	}

			
	}
	catch(e)
	{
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
<TH> ID </TH>
<TH> ACCT ID </TH>
<TH> FIRST HOLDER NAME </TH>
<TH> CLIENT ID </TH>
<TH> BRANCH CODE </TH>
<TH> BRANCH NAME </TH>
<TH> STATUS CODE </TH>
<TH> ACCOUNT TYPE</TH>
<TH> FIRST HOLDER <BR/> PAN </TH>
<TH> BENEFICIARY <BR/> STATUS </TH>
<TH>ENTRY BY / ON</TH>
<TH>AUTHO BY / ON</TH>
<TH>AC OPEN DATE</TH>
</THEAD>
<TBODY>
                    
<xsl:for-each select="NewDataSet/CLIENT_ACCTS">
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
'<xsl:value-of select="CLIENT_ID" />',
"<xsl:value-of select='FIRST_HOLDER_NAME' />",
'<xsl:value-of select="ACCT_TYPE" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="STATUS_CODE" />',
'<xsl:value-of select="BENEFICIARY_STATUS_CODE" />'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";



this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="ACCT_ID" />',
'<xsl:value-of select="CLIENT_ID" />',
"<xsl:value-of select='FIRST_HOLDER_NAME' />",
'<xsl:value-of select="ACCT_TYPE" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="STATUS_CODE" />',
'<xsl:value-of select="BENEFICIARY_STATUS_CODE" />'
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
<TD><xsl:value-of select="ID" /> </TD>
<TD> <xsl:value-of select="ACCT_ID" /> </TD>
<TD> <xsl:value-of select="FIRST_HOLDER_NAME" /> </TD>
<TD> <xsl:value-of select="CLIENT_ID" /> </TD>
<TD> <xsl:value-of select="BRANCH_CODE" /> </TD>
<TD> <xsl:value-of select="BRANCH_NAME" /> </TD>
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
<br/>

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
REJECTED AT BO 
<br/>
<input type="button" value="View" class="inputbutton">
<xsl:attribute name="onclick">
	alert('Reason : <xsl:value-of select="REJ_REASON_DESCRIPTION"/>');
</xsl:attribute>
</input>
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1011]">
 PENDING FOR DOUBLE AUTHORISATION 
</xsl:when>

</xsl:choose>
</TD>
<TD> 
<xsl:choose>
<xsl:when test="ACCT_TYPE[. = 00]">
INDIVIDUAL 
</xsl:when>
<xsl:when test="ACCT_TYPE[. = 01]">
CORPORATE
</xsl:when>
<xsl:when test="ACCT_TYPE[. = 02]">
CLEARING MEMBER
</xsl:when>
</xsl:choose>
</TD>
<TD> <xsl:value-of select="FIRST_HOLDER_PAN" /> </TD>
<TD> <xsl:value-of select="DESCRIPTION" /> </TD>
<TD> <xsl:value-of select="ENTRY_BY" /> &#160;  <xsl:value-of select="ENTRY_ON" /> </TD>
<TD> <xsl:value-of select="AUTHORISED_BY" /> &#160; <xsl:value-of select="AUTHORISED_ON" /> </TD>

<!--TD-->
<input type="hidden">
<xsl:attribute name="value"><xsl:value-of select="ACCT_TYPE"/> </xsl:attribute>
</input>
<!--/TD-->
<TD> <xsl:value-of select="AC_OPEN_DATE" /> </TD>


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

  
<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function ShowReason(sReason,kycNo,statusCode)
{
	if(sReason!='')
	{
	if(statusCode==1003)
	{
	alert(kycNo+": Reason for Cancellation" + "\n"+ "---------------------------------------" +"\n"+ sReason);
	}
	else
	{
	alert(kycNo+": Reason for Rejection" + "\n"+ "---------------------------------------" +"\n"+ sReason);
	}
	}
}
function setReturnValue(ClientId,BoRefNo,Status,KRACode)
{
	alert(Status);
	alert(KRACode);
	document.all("hdnSelectedClient").value  =ClientId;
	document.all("HdnBoRefNo").value = BoRefNo;
	var	objModifyButton = document.getElementById('cmdModify1');
	
	if (objModifyButton != null)
	{
	
		if (Status == 1009 ||Status == 1013 || Status == 1010 || Status == 1004 ) 
			objModifyButton.disabled = true ;
		else
			objModifyButton.disabled = false; 
	}
	
	if (objModifyButton != null)
	{
		//if(KRACode == 1)
		//{
			if(Status == 1007)	
			{
				objModifyButton.disabled = true ;
			}	
		//}
			
	}
	
	
}


</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> SR NO</TH>
<TH> KRA CODE</TH>
<TH> BO KYC REF NUMBER</TH>
<TH> ACKNOWLEDGE NUMBER</TH>
<TH> CLIENT ID</TH>
<TH> KRA HOLDER NAME </TH>
<TH> ENTITY TYPE </TH>
<TH> BO STATUS </TH>
<TH> KYC STATUS </TH>
<TH> PAN </TH>
<TH> ENTRY BY / ON</TH>
<TH> AUTH BY / ON </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/KRA_ACCTS">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="CLIENT_ID" />','<xsl:value-of select="BO_REF_NUMBER" />','<xsl:value-of select="STATUS_CODE" />','<xsl:value-of select="KRA_CODE" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";

this.className="XMLgridRow_selected";
lastRowSelected = this; 
ShowReason('<xsl:value-of select="REJECTION_REASON" />','<xsl:value-of select="BO_REF_NUMBER" />','<xsl:value-of select="STATUS_CODE" />');
</xsl:attribute>

<TD><xsl:value-of select="ID"/> </TD>
<TD>
<xsl:choose>
<xsl:when test="KRA_CODE[. = 1]">
	NDML
</xsl:when>
<xsl:when test="KRA_CODE[. = 2]">
	CVL KRA
</xsl:when>
<xsl:when test="KRA_CODE[. = 3]">
	CKYC
</xsl:when>
</xsl:choose>
 </TD>

<TD><xsl:value-of select="BO_REF_NUMBER"/> </TD>
<TD><xsl:value-of select="KRA_ACKNOWLEDGEMENT_NO"/> </TD>
<TD><xsl:value-of select="CLIENT_ID"/> </TD>
<TD><xsl:value-of select="HOLDER_NAME"/> </TD>
<TD><xsl:value-of select="ENTITY_TYPE"/> </TD>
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
EXPORTED TO KRA
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1005]">
EXPORTED TO HO
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1006]">
REJECTED BY KRA IMPORT
</xsl:when>

<xsl:when test="STATUS_CODE[. = 1007]">
CAPTURED AT KRA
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

<xsl:when test="STATUS_CODE[. = 1013]">
REJECTED AT BO
</xsl:when>

</xsl:choose>
</TD>
<TD><xsl:value-of select="KYC_STATUS"/></TD>
<TD><xsl:value-of select="PAN"/></TD>

<TD><xsl:value-of select="ENTRY_BY"/>  &#160; <xsl:value-of select="ENTRY_ON"/></TD>
<TD>
<xsl:if test='string-length(AUTHORISED_BY)!=0'>
<xsl:value-of select="AUTHORISED_BY"/> &#160; <xsl:value-of select="AUTHORISED_ON"/>
</xsl:if></TD>
<TD style="display:none"><xsl:value-of select="REJECTION_REASON"/></TD>

</TR>
</xsl:for-each>


<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
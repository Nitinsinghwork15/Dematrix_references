<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var IdNo="1";
var Mode = "" ;
					
function setReturnValue()
{
	//document.all("hdnBatchNo").value=BatchNo;
	//document.all("hdnLocationId").value=LocationId;
}

function chkAccept(mCtrl)
{
	document.all["chkAcc"+mCtrl.value].checked = true;
	document.all["chkRej"+mCtrl.value].checked = false;
	document.all["chkHold"+mCtrl.value].checked = false;
	document.getElementById("cmdReasons"+mCtrl.value).disabled=true;
}
function chkReject(mCtrl)
{
	document.all["chkRej"+mCtrl.value].checked = true;
	document.all["chkAcc"+mCtrl.value].checked = false;
	document.all["chkHold"+mCtrl.value].checked = false;
	
	document.getElementById("cmdReasons"+mCtrl.value).disabled=false;
	document.all("hdnReasonType").value="REJECTION";
}

function chkHold(mCtrl)
{
	document.all["chkRej"+mCtrl.value].checked = false;
	document.all["chkAcc"+mCtrl.value].checked = false;
	document.all["chkHold"+mCtrl.value].checked = true;
	
	document.getElementById("cmdReasons"+mCtrl.value).disabled=false;
	document.all("hdnReasonType").value="HOLD";
}
					
</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Document Type</TH> 
	<TH>Document Received from Type</TH>
	<TH>Received From Description</TH>
	<TH>Inward ID</TH> 
	<TH>Inward User ID</TH>
	<TH>Date of Inward</TH>
	<TH>Application Form No.</TH>
	<TH>Accept</TH>
	<TH>Reject</TH>
	<TH>Hold</TH>
	<TH>Accepted Rejected Flag</TH>
	<TH>Set Rejection/Hold Reason</TH>
	
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DTS_BatchDetails">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue();
/*if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;*/
</xsl:attribute>
<font size="2">

	<TD><xsl:value-of select="DOCUMENT_TYPE_DESC"/> </TD>
	<TD><xsl:value-of select="DOCUMENT_FROM_DESC"/> </TD>
	<TD><xsl:value-of select="RECEIVED_FROM_DESC"/></TD>
	<TD><xsl:value-of select="INWARD_ID"/></TD>
	<TD><xsl:value-of select="ENTRY_BY"/></TD>
	<TD><xsl:value-of select="ENTRY_ON"/></TD>
	<TD><xsl:value-of select="APP_FORM_NO"/></TD>
	
	<xsl:if test='string-length(HO_ACCEPTED_REJECTED_FLAG)=0'>
		<TD><input type="radio" onClick="chkAccept(this);"  >
		<xsl:attribute name="name">optGrp<xsl:value-of select="INWARD_ID"/>	</xsl:attribute>
		<xsl:attribute name="id">optAcc</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INWARD_ID"/></xsl:attribute>
		</input></TD>
		<TD><input type="radio" onClick="chkReject(this);" >
		<xsl:attribute name="name">optGrp<xsl:value-of select="INWARD_ID"/>	</xsl:attribute>
		<xsl:attribute name="id">optRej</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INWARD_ID"/></xsl:attribute>
		</input></TD>
		<TD><input type="radio" onClick="chkHold(this);" >
		<xsl:attribute name="name">optGrp<xsl:value-of select="INWARD_ID"/>	</xsl:attribute>
		<xsl:attribute name="id">optHold</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INWARD_ID"/></xsl:attribute>
		</input></TD>
	</xsl:if>
	<xsl:if test='string-length(HO_ACCEPTED_REJECTED_FLAG)!=0'>
	<td></td>
	<td></td>
	<td></td>
	</xsl:if>
	<td>
	<xsl:choose>
		<xsl:when test="HO_ACCEPTED_REJECTED_FLAG[. = 'A']">
		Accepted
		</xsl:when>				
	</xsl:choose>
	<xsl:choose>
		<xsl:when test="HO_ACCEPTED_REJECTED_FLAG[. = 'R']">
		Rejected
		</xsl:when>				
	</xsl:choose>
	<xsl:choose>
		<xsl:when test="HO_ACCEPTED_REJECTED_FLAG[. = 'H']">
		Hold
		</xsl:when>				
	</xsl:choose>
	</td>
	<xsl:if test='string-length(HO_ACCEPTED_REJECTED_FLAG)!=0'>
		<td>
			<input type="button" value="Reasons" class="inputButton">
			<xsl:attribute name="id">cmdReasons<xsl:value-of select="INWARD_ID"/></xsl:attribute>
			<xsl:attribute name="name">optGrp1<xsl:value-of select="INWARD_ID"/>	</xsl:attribute>
			<xsl:attribute name="onclick">GetReasons('<xsl:value-of select="DOCUMENT_TYPE_CODE"/>','<xsl:value-of select="INWARD_ID"/>','<xsl:value-of select="REJECTION_ONHOLD_REASON"/>')</xsl:attribute>
			</input>
		</td>
	</xsl:if>
	<xsl:if test='string-length(HO_ACCEPTED_REJECTED_FLAG)=0'>
	<td>
			<input type="button" value="Reasons" class="inputButton">
			<xsl:attribute name="id">cmdReasons<xsl:value-of select="INWARD_ID"/></xsl:attribute>
			<xsl:attribute name="name">optGrp1<xsl:value-of select="INWARD_ID"/></xsl:attribute>
			<xsl:attribute name="onclick">cmdSetRejectionReason_onclick('<xsl:value-of select="DOCUMENT_TYPE_CODE"/>')</xsl:attribute>
			</input>
	</td>
	</xsl:if>	
	
	<TD style="display:none">
		<input type="checkbox" >
		<xsl:attribute name="name">optAcc</xsl:attribute>
		<xsl:attribute name="id">chkAcc<xsl:value-of select="INWARD_ID"/>	</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INWARD_ID"/></xsl:attribute>
		</input>
		<input type="checkbox" >
		<xsl:attribute name="name">optRej</xsl:attribute>
		<xsl:attribute name="id">chkRej<xsl:value-of select="INWARD_ID"/>	</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INWARD_ID"/></xsl:attribute>
		</input>
		<input type="checkbox" >
		<xsl:attribute name="name">optHold</xsl:attribute>
		<xsl:attribute name="id">chkHold<xsl:value-of select="INWARD_ID"/>	</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INWARD_ID"/></xsl:attribute>
		</input>
		
	</TD>
	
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

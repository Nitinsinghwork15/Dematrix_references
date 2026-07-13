<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;

function setReturnValue
(INST_ID
,FREEZE_ID
,INST_TYPE
,CLIENT_ID
,EXEC_DATE
,BO_STATUS
,ENTRY_BY
,FROZEN_FOR
,FREEZE_REASON
,FREEZE_DESC
,USER_REMARK
,LAST_MODIFIED_ON
,BO_STATUS_DESC
,FIRST_HOLDER_NAME
,SECOND_HOLDER_NAME
,THIRD_HOLDER_NAME
,FREEZE_EXPIRY_DATE
,FREEZE_INITIATED_BY
,FREEZE_SUB_OPTION
,CAN_RELEASE
,CAN_CANCEL
,CAN_REJECT
,FREEZE_LEVEL
,ACTIVATION_TYPE
,DATE_OF_RECEIPT
)
{

if(ACTIVATION_TYPE=='1')
{
	document.all("rdoCurrent").checked=true;
	document.all("rdoFutureDated").checked=false;
}
else
{
	document.all("rdoCurrent").checked=false;
	document.all("rdoFutureDated").checked=true;
}

if(FREEZE_LEVEL=='F' || FREEZE_LEVEL=='U')
{
	document.all("optCDSL").checked=true;
	document.all("optBackOffice").checked=false;
}
else
{
	document.all("optCDSL").checked=false;
	document.all("optBackOffice").checked=true;
}
if(INST_TYPE=='F')
{
	document.all("txtFreezeID").readOnly=true;
}
else
{
}
document.all("lstFreezeInitiatedBy").value= FREEZE_INITIATED_BY;
document.all("lstFrzSubOpt").value= FREEZE_SUB_OPTION;
document.all("txtInstNo").value = INST_ID ;
document.all("txtFreezeID").value = FREEZE_ID ;
document.all("txtStatus").value  = BO_STATUS_DESC;
document.all("txtDpId").value = CLIENT_ID.substring(0,8);
document.all("txtClientId").value = CLIENT_ID.substring(8,16);
document.all("lstFrzLevel").value = FROZEN_FOR;

if(FREEZE_EXPIRY_DATE=="")
	document.all("txtExpiryDate").value ="dd/mm/yyyy" ;
else
	document.all("txtExpiryDate").value = FREEZE_EXPIRY_DATE;

if(EXEC_DATE=="")
	document.all("txtExecutionDate").value ="dd/mm/yyyy" ;
else
	document.all("txtExecutionDate").value = EXEC_DATE;
		
document.all("lstFrzReason").value  = FREEZE_REASON;
document.all("txtFrzDesc").value  = FREEZE_DESC;
document.all("txtRemark").value  = USER_REMARK;
document.all("hdnBoStatus").value  = BO_STATUS;
document.all("hdnEntryBy").value  = ENTRY_BY;
document.all("txtFirstHolderName").value = FIRST_HOLDER_NAME;
document.all("txtSecondHolderName").value = SECOND_HOLDER_NAME;
document.all("txtThirdHolderName").value = THIRD_HOLDER_NAME;

document.all("trStatus").style.display="inline";
document.all("trInstNo").style.display="inline";
document.all("cmdSave").style.display="none";
document.all("cmdUpdate").style.display ="inline";
document.all("cmdNew").style.display ="inline";
document.all("cmdClearDetails").style.display="inline";	

if(DATE_OF_RECEIPT != "")
{
	document.all("txtReceiptDate").value = DATE_OF_RECEIPT;
}
else
{
	document.all("txtReceiptDate").value = "dd/mm/yyyy";
}

if(BO_STATUS == 1001)
{
	document.all("cmdRelease").style.display ="inline";
	document.all("cmdReject").style.display ="inline";
	return ;
}		
if(BO_STATUS == 1002)
{
	document.all("cmdRelease").style.display ="none";
	document.all("cmdReject").style.display ="inline";
	document.all("cmdUpdate").style.display ="none";
	return;
}
if(BO_STATUS == 1003 )
{
	document.all("trRejectionReason").style.display ="inline";
	document.all("cmdRelease").style.display ="none";
	document.all("cmdReject").style.display ="none";
	return;
}
if(BO_STATUS == 1004 )
{
	document.all("cmdRelease").style.display ="none";
	document.all("cmdReject").style.display ="none";	
	document.all("cmdUpdate").style.display ="none";
	return;
}
if(BO_STATUS == 1006 )
{
	document.all("cmdRelease").style.display ="none";
	document.all("cmdReject").style.display ="none";
	document.all("cmdUpdate").style.display ="none";
	return;
}
if(BO_STATUS == 1007 )
{
	document.all("cmdRelease").style.display ="none";
	document.all("cmdReject").style.display ="none";	
	document.all("cmdUpdate").style.display ="none";
	return;
}
if(BO_STATUS == 1013)
{
	//document.all("trRejectionReason").style.display ="inline";
	document.all("cmdRelease").style.display ="none";
	document.all("cmdReject").style.display ="none";
	document.all("cmdUpdate").style.display ="none";
	return;
}

}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> CLIENT ID </TH>
<TH> INST ID </TH>
<TH> FREEZE ID </TH>
<TH> STATUS </TH>
<TH> INST <br/>TYPE </TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/FREEZE_INSTRUCTION">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue("<xsl:value-of select="INST_ID"/>",
"<xsl:value-of select="FREEZE_ID"/>",
"<xsl:value-of select="INST_TYPE"/>",
"<xsl:value-of select="CLIENT_ID"/>",
"<xsl:value-of select="EXECUTION_DATE"/>",
"<xsl:value-of select="BO_STATUS"/>",
"<xsl:value-of select="ENTRY_BY"/>",
"<xsl:value-of select="FROZEN_FOR"/>",
"<xsl:value-of select="FREEZE_REASON"/>",
"<xsl:value-of select="FREEZE_DESC"/>",
"<xsl:value-of select="USER_REMARK"/>",
"<xsl:value-of select="LAST_MODIFIED_ON"/>",
"<xsl:value-of select="BO_STATUS_DESC"/>",
"<xsl:value-of select="FIRST_HOLDER_NAME"/>",
"<xsl:value-of select="SECOND_HOLDER_NAME"/>",
"<xsl:value-of select="THIRD_HOLDER_NAME"/>",
"<xsl:value-of select="FREEZE_EXPIRY_DATE"/>",
"<xsl:value-of select="FREEZE_INITIATED_BY"/>",
"<xsl:value-of select="FREEZE_SUB_OPTION"/>",
"<xsl:value-of select="CAN_RELEASE"/>",
"<xsl:value-of select="CAN_CANCEL"/>",
"<xsl:value-of select="CAN_REJECT"/>",
"<xsl:value-of select="FREEZE_LEVEL"/>",
"<xsl:value-of select="ACTIVATION_TYPE"/>",
"<xsl:value-of select="DATE_OF_RECEIPT"/>"
);

if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>

<font size="2">

<TD><xsl:value-of select="CLIENT_ID"/></TD>
<TD><xsl:value-of select="INST_ID"/></TD>
<TD><xsl:value-of select="FREEZE_ID"/>  </TD>
<TD><xsl:value-of select="BO_STATUS_DESC"/>  </TD>
<TD><xsl:value-of select="INST_TYPE"/>  </TD>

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
</xsl:stylesheet>  
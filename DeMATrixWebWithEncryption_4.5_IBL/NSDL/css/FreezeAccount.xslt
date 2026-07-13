<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;


function setReturnValue(INST_ID,CLIENT_ID,FREEZE_LEVEL,QUANTITY,EXEC_DATE,FREEZE_REASON,FREEZE_DESC,USER_REMARK,BO_STATUS,LastModified,InstType,CanCancel,CanRelease,CanReject,BO_STATUS_DESC,FIRST_HOLDER_NAME,COMPANY_NAME)
{
	
document.all("txtInstNo").style.display	="block";
document.all("lblInstNo").style.display	="block";
document.all("txtStatus").style.display	="block";
document.all("lblStatus").style.display	="block";

if(InstType=='F')
{
	optFreeze_onClick();
}
else
{
	optUnfreeze_onClick();
}

document.all("cmdSave").style.display	="none";
document.all("cmdClearDetails").style.display	="none";	
document.all("cmdNew").style.display	="inline";	

document.all("txtInstNo").value = INST_ID ;
//document.all("hdnInstNo").value = INST_ID ;
document.all("txtClientId").value = CLIENT_ID;
document.all("lstFrzLevel").value = FREEZE_LEVEL;

document.all("txtQty").value  = QUANTITY;
document.all("txtExecDate").value  = EXEC_DATE;
document.all("lstFrzReason").value  = FREEZE_REASON;
document.all("txtFrzDesc").value  = FREEZE_DESC;
document.all("txtRemark").value  = USER_REMARK;
document.all("txtStatus").value  = BO_STATUS_DESC;
document.all("hdnBoStatus").value  = BO_STATUS;
document.all("txtClientName").value = FIRST_HOLDER_NAME;
if(BO_STATUS!= 1001)
{
	document.all("cmdUpdate").style.display	="none";
}
else
{
	document.all("cmdUpdate").style.display	="inline";
}

try
{
		
	if (CanCancel=='Y')
		document.all("cmdCancel").style.display  ="inline" ;	
	else 			
		document.all("cmdCancel").style.display  ="none" ;					
}
catch(e){}
	
	try
	{
	if (CanRelease=='Y')
		document.all("cmdRelease").style.display  ="inline" ;	
	else 			
		document.all("cmdRelease").style.display  ="none" ;					
	}
	catch(e){}
	try
	{
		if (CanReject=='Y')
		{
			
			document.all("cmdReject").style.display  ="inline" ;	
			//document.all("cmdReject").disabled  = false;		
		}
		else 			
		{
			
			//document.all("cmdReject").disabled  = true;		
			document.all("cmdReject").style.display  ="none" ;							
		}
	}
	catch(e){}
	
	document.all("hdnLastModifiedOn").value  = LastModified;
	if(InstType=="F")
	{
		document.all("hdnInstCode").value  = "S";
	}
	else
	{
		document.all("hdnInstCode").value  = "T";
	}
	
	if((document.all("cmdReject").style.display  =="inline" )||
	   (document.all("cmdCancel").style.display  =="inline" ))
	{
		document.all("cmdSetRejectionReason").style.display  ="inline" 
	}


}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> CLIENT ID </TH>
<TH> QUANTITY </TH>
<TH> BO STATUS </TH>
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
setReturnValue(
'<xsl:value-of select="INST_ID"/>','<xsl:value-of select="CLIENT_ID"/>',
'<xsl:value-of select="FREEZE_LEVEL"/>',
'<xsl:value-of select="QUANTITY"/>','<xsl:value-of select="EXECUTION_DATE"/>',
'<xsl:value-of select="FREEZE_REASON"/>','<xsl:value-of select="FREEZE_DESC"/>',
'<xsl:value-of select="USER_REMARK"/>','<xsl:value-of select="BO_STATUS"/>',
'<xsl:value-of select="LAST_MODIFIED_ON"/>','<xsl:value-of select="INST_TYPE"/>',
'<xsl:value-of select="CAN_CANCEL"/>','<xsl:value-of select="CAN_RELEASE"/>',
'<xsl:value-of select="CAN_REJECT"/>','<xsl:value-of select="BO_STATUS_DESC"/>',
'<xsl:value-of select="FIRST_HOLDER_NAME"/>','<xsl:value-of select="COMPANY_NAME"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>

<font size="2">

<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="QUANTITY"/>  </TD>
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
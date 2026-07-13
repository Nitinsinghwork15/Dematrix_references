<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;

function setReturnValue(
INST_ID,CLIENT_ID,FREEZE_LEVEL,ISIN,QUANTITY,
EXEC_DATE,FREEZE_REASON,FREEZE_DESC,USER_REMARK,BO_STATUS,LastModified,InstType,
CanCancel,CanRelease,CanReject,BO_STATUS_DESC,FIRST_HOLDER_NAME,COMPANY_NAME,
INSTRUCTION_NO,OTHER_INST_NO,
FIRST_HOLDER_NAME,SECOND_HOLDER_NAME,THIRD_HOLDER_NAME,
FIRST_HOLDER_PAN,SECOND_HOLDER_PAN,THIRD_HOLDER_PAN,
FIRST_HOLDER_PAN_FLAG,SECOND_HOLDER_PAN_FLAG,THIRD_HOLDER_PAN_FLAG)
{
	
document.all("txtInstNo").style.display	="inline";
document.all("lblInstNo").style.display	="inline";

document.all("txtUnfreezeInstId").style.display	="inline";
document.all("lblUnfreezeInstId").style.display	="inline";

document.all("txtFreezeInstNo").style.display	="inline";
document.all("lblFreezeInstNo").style.display	="inline";

document.all("txtUnfreezeInstNo").style.display	="inline";
document.all("lblUnfreezeInstNo").style.display	="inline";

document.all("txtStatus").style.display	="inline";
document.all("lblStatus").style.display	="inline";


document.all("hdnFirstHldrName").value=FIRST_HOLDER_NAME;
document.all("hdnSecondHldrName").value=SECOND_HOLDER_NAME;
document.all("hdnThirdHldrName").value=THIRD_HOLDER_NAME;
document.all("hdnFirstHldrPan").value=FIRST_HOLDER_PAN;
document.all("hdnSecondHldrPan").value=SECOND_HOLDER_PAN;
document.all("hdnThirdHldrPan").value=THIRD_HOLDER_PAN;
document.all("hdnFirstHldrPanFlag").value=FIRST_HOLDER_PAN_FLAG;
document.all("hdnSecondHldrPanFlag").value=SECOND_HOLDER_PAN_FLAG;
document.all("hdnThirdHldrPanFlag").value=THIRD_HOLDER_PAN_FLAG;


//CanCancel,CanRelease,CanReject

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
document.all("txtISIN").value = ISIN;
document.all("txtISINShortName").value = COMPANY_NAME;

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
			document.all("cmdSetRejectionReason").style.display  ="inline" ;	
			//document.all("cmdReject").disabled  = false;		
		}
		else 			
		{
			
			//document.all("cmdReject").disabled  = true;		
			document.all("cmdReject").style.display  ="none" ;	
			document.all("cmdSetRejectionReason").style.display  ="none" ;							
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
		document.all("cmdSetRejectionReason").style.display  ="inline" ;
	}
	else
	{
		document.all("cmdSetRejectionReason").style.display  ="none" ;
	}
	
	//CanCancel,CanRelease,CanReject
	document.all("hdnCanCancel").value = CanCancel;
	document.all("hdnCanRelease").value = CanRelease;
	document.all("hdnCanReject").value = CanReject;
	var inst_code="";
	if(InstType=="F")
	{
		inst_code="S"
	}
	
	if(InstType=="U")
	{
		inst_code="T"
	}
	
	document.all("hdnInstId").value=inst_code+"#"+INST_ID+"$"+LastModified;
	if(InstType=="F")
	{
		
		document.all("txtInstNo").value = INST_ID ;
		document.all("txtUnfreezeInstId").value = "" ;
		document.all("txtFreezeInstNo").value = INSTRUCTION_NO ;
		document.all("txtUnfreezeInstNo").value = "";
	}
	if(InstType=="U")
	{
		document.all("txtUnfreezeInstId").value = INST_ID;	
		document.all("txtInstNo").value = "";
		document.all("txtUnfreezeInstNo").value = INSTRUCTION_NO ;
		document.all("txtFreezeInstNo").value = OTHER_INST_NO;
	}
	if(InstType=="U")
	{
		document.all("optFreeze").disabled=true;
	}
	
		
	document.all("txtInstNo").readOnly = true;
	document.all("lblInstNo").readOnly = true;

	document.all("txtUnfreezeInstId").readOnly = true;
	document.all("lblUnfreezeInstId").readOnly = true;

	document.all("txtFreezeInstNo").readOnly = true;
	document.all("lblFreezeInstNo").readOnly = true;

	document.all("txtUnfreezeInstNo").readOnly = true;
	document.all("lblUnfreezeInstNo").readOnly = true;

	document.all("txtStatus").style.display	="inline";
	document.all("lblStatus").style.display	="inline";

	var BoStatus =BO_STATUS;
	SetUnfreezeOpt(BoStatus*1);
	
	if( BO_STATUS==1002 || BO_STATUS==1003 )
	{
		document.all("txtClientId").readOnly = true;
		document.all("txtISIN").readOnly = true;
		document.all("txtQty").readOnly = true;
		document.all("txtExecDate").readOnly = true;
		document.all("txtFrzDesc").readOnly = true;
		document.all("txtRemark").readOnly = true;
		document.all("lstFrzLevel").disabled = true;
		document.all("lstFrzReason").disabled = true;
		document.all("txtInstNo").readOnly = true;
		document.all("txtFreezeInstNo").readOnly = true;
		document.all("txtUnfreezeInstId").readOnly = true;
		document.all("txtUnfreezeInstNo").readOnly = true;
		document.all("txtStatus").readOnly = true;
	}
	else
	{
		document.all("txtClientId").readOnly = false;
		document.all("txtISIN").readOnly = false;
		document.all("txtQty").readOnly = false;
		document.all("txtExecDate").readOnly = false;
		document.all("txtFrzDesc").readOnly = false;
		document.all("txtRemark").readOnly = false;
		document.all("lstFrzLevel").disabled = false;
		document.all("lstFrzReason").disabled = false;
		document.all("txtInstNo").readOnly = false;
		document.all("txtFreezeInstNo").readOnly = false;
		document.all("txtUnfreezeInstId").readOnly = false;
		document.all("txtUnfreezeInstNo").readOnly = false;
		document.all("txtStatus").readOnly = false;
	}
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> INST <br/>TYPE </TH>
<TH> INST ID </TH>
<TH> CLIENT ID </TH>
<TH> CLIENT NAME </TH>
<TH> ISIN </TH>
<TH> BO STATUS </TH>
<TH> ENTRY BY </TH>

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
'<xsl:value-of select="FREEZE_LEVEL"/>','<xsl:value-of select="ISIN"/>',
'<xsl:value-of select="QUANTITY"/>','<xsl:value-of select="EXECUTION_DATE"/>',
'<xsl:value-of select="FREEZE_REASON"/>','<xsl:value-of select="FREEZE_DESC"/>',
'<xsl:value-of select="USER_REMARK"/>','<xsl:value-of select="BO_STATUS"/>',
'<xsl:value-of select="LAST_MODIFIED_ON"/>','<xsl:value-of select="INST_TYPE"/>',
'<xsl:value-of select="CAN_CANCEL"/>','<xsl:value-of select="CAN_RELEASE"/>',
'<xsl:value-of select="CAN_REJECT"/>','<xsl:value-of select="BO_STATUS_DESC"/>',
'<xsl:value-of select="FIRST_HOLDER_NAME"/>','<xsl:value-of select="COMPANY_NAME"/>',
'<xsl:value-of select="INSTRUCTION_NO"/>','<xsl:value-of select="OTHER_INST_NO"/>',
'<xsl:value-of select="FIRST_HOLDER_NAME"/>','<xsl:value-of select="SECOND_HOLDER_NAME"/>',
'<xsl:value-of select="THIRD_HOLDER_NAME"/>','<xsl:value-of select="FIRST_HOLDER_PAN"/>',
'<xsl:value-of select="SECOND_HOLDER_PAN"/>','<xsl:value-of select="THIRD_HOLDER_PAN"/>',
'<xsl:value-of select="FIRST_HOLDER_PAN_FLAG"/>','<xsl:value-of select="SECOND_HOLDER_PAN_FLAG"/>',
'<xsl:value-of select="THIRD_HOLDER_PAN_FLAG"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="INST_TYPE_DESCR"/>  </TD>
<TD><xsl:value-of select="INST_ID"/></TD>
<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<TD><xsl:value-of select="BO_STATUS_DESC"/> 
<xsl:if test="BO_STATUS[. = 1013 or . = 54]" >
				
					<br/>
					<xsl:if test="INST_TYPE[. = 'F']">	
						<input type="button" value="Reasons" class="inputbutton">	
							<xsl:attribute name="onclick">GetReasons('S','<xsl:value-of select="REJ_REASON_CODE" />','<xsl:value-of select="INST_ID" />','<xsl:value-of select="DPM_REASON_CODE1" />~<xsl:value-of select="DPM_REASON_CODE2" />~<xsl:value-of select="DPM_REASON_CODE3" />~<xsl:value-of select="DPM_REASON_CODE4" />');</xsl:attribute>
						</input>
					</xsl:if>
						
						<xsl:if test="INST_TYPE[. = 'U']">
							<input type="button" value="Reasons" class="inputbutton">	
								<xsl:attribute name="onclick">GetReasons('T','<xsl:value-of select="REJ_REASON_CODE" />','<xsl:value-of select="INST_ID" />','<xsl:value-of select="DPM_REASON_CODE1" />~<xsl:value-of select="DPM_REASON_CODE2" />~<xsl:value-of select="DPM_REASON_CODE3" />~<xsl:value-of select="DPM_REASON_CODE4" />');</xsl:attribute>
							</input>
						</xsl:if> 
					
			</xsl:if>	
	
 </TD>
<TD><xsl:value-of select="ENTRY_BY"/>  </TD>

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
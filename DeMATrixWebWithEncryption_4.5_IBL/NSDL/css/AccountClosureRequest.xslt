<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;


function setReturnValue(INST_ID,CLIENT_ID,BENEFICIARY_STATUS,ACCT_CLOSURE_REASON,ENTRY_ON,BUSINESS_DATE,USER_REMARK,BO_STATUS,LastModified,BO_STATUS_DESC,FIRST_HOLDER_NAME,CanCancel,CanRelease,CanReject)
{

document.all("txtInstId").style.display	="block";
//document.all("lblInstId").style.display	="block";
document.all("txtBOStatus").style.display	="block";
//document.all("lblStatus").style.display	="block";

document.all("txtClientName").value = FIRST_HOLDER_NAME;
document.all("txtInstId").value = INST_ID ;
document.all("txtClientId").value = CLIENT_ID;
document.all("lstBeneficiaryStatus").value  = BENEFICIARY_STATUS;
document.all("txtAcctClosureReason").value = ACCT_CLOSURE_REASON;
//document.all("txtEntryOn").value = ENTRY_ON;

document.all("txtBusinessDate").value  = BUSINESS_DATE;
document.all("txtUserRemark").value  = USER_REMARK;
document.all("txtBOStatus").value  = BO_STATUS_DESC;
document.all("hdnBoStatus").value  = BO_STATUS;

if(BO_STATUS == 1001)
{
document.all("cmdUpdate").style.display	="inline";
document.all("cmdCancel").style.display  ="inline" ;	
document.all("cmdRelease").style.display  ="inline" ;	
document.all("cmdReject").style.display  ="inline" ;	
document.all("cmdSave").style.display  ="none" ;	
return ;
}
if(BO_STATUS == 1002)
{
document.all("cmdUpdate").style.display	= "none";
document.all("cmdCancel").style.display = "inline" ;
document.all("cmdReject").style.display = "none" ;		
document.all("cmdRelease").style.display = "none" ;	
document.all("cmdSave").style.display = "none" ;	
return ;
}
if(BO_STATUS == 1003 )
{
document.all("cmdUpdate").style.display	= "none";
document.all("cmdCancel").style.display = "none" ;
document.all("cmdReject").style.display = "none" ;		
document.all("cmdRelease").style.display = "none" ;	
document.all("cmdSave").style.display = "none" ;
return ;
}
else
{
document.all("cmdUpdate").style.display	= "inline" ;
document.all("cmdCancel").style.display  = "inline" ;
document.all("cmdReject").style.display  = "inline" ;	
document.all("cmdRelease").style.display = "inline" ;
document.all("cmdSave").style.display  = "inline" ;
return ;
}

/*if(BO_STATUS!= 1001)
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
	
	if((document.all("cmdReject").style.display  =="inline" )||
	   (document.all("cmdCancel").style.display  =="inline" ))
	{
		document.all("cmdSetRejectionReason").style.display  ="inline" 
	}

*/

}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> CLIENT ID </TH>
<TH> CLIENT_NAME </TH>
<TH> CLOSURE_DATE </TH>

 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ACCT_CLOSURE_INSTRUCTION">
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
'<xsl:value-of select="BENEFICIARY_STATUS"/>','<xsl:value-of select="ACCT_CLOSURE_REASON"/>',
'<xsl:value-of select="ENTRY_ON"/>','<xsl:value-of select="BUSINESS_DATE"/>',
'<xsl:value-of select="USER_REMARK"/>','<xsl:value-of select="BO_STATUS"/>',
'<xsl:value-of select="LAST_MODIFIED_ON"/>','<xsl:value-of select="BO_STATUS_DESC"/>',
'<xsl:value-of select="FIRST_HOLDER_NAME"/>','<xsl:value-of select="CAN_CANCEL"/>',
'<xsl:value-of select="CAN_RELEASE"/>','<xsl:value-of select="CAN_REJECT"/>'

);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>

<font size="2">

<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/>  </TD>
<TD><xsl:value-of select="ENTRY_ON"/>  </TD>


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
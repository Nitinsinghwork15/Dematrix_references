<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
					
function setReturnValue(COUNTER_REJECTION_ID,
CLIENT_ID,	
INST_DISCRPTION	,SLIP_SERIES,SLIP_NO,ENTRY_ON,ENTRY_BY,REJ_REASON_CODE,INST_CODE,
STATUS,REMARKS,ISIN,Quantity,NOOFCERT ,	NOOFSCRIPT,	EXECUTION_DATE)
{
	
	if(document.all("optSrchPOA").checked==true)
	{
		document.all("optPOA").checked=true;
		document.all("TRClient").style.display="none";
		document.all("TRPOA").style.display="inline";
		document.all("txtPOAIds").value=CLIENT_ID;
		//optSrchClient_Click();
	}
	else
	{
		document.all("optClient").checked=true;
		document.all("TRClient").style.display="inline";
		document.all("TRPOA").style.display="none";
		document.all("txtRequesterId").value=CLIENT_ID.substring(8,16);
	}
	
	document.all("hdnId").value  = COUNTER_REJECTION_ID;

	
	document.all("txtRejectionID").value  =COUNTER_REJECTION_ID;
	
	document.all("ddlInstCode").style.display="none";
	document.all("ddlInstCode").style.visibility="hidden";

	document.all("txtInstType").style.visibility="visible";
	document.all("txtInstType").style.display="block";
	document.all("txtInstType").value=INST_DISCRPTION; 
	
	document.all("ddlInstCode").value = INST_CODE;

	document.all("txtBusinessDate").value=ENTRY_ON;

	document.all("txtSlipNo").value=SLIP_NO; 
	document.all("txtSlipSeries").value=SLIP_SERIES; 
	document.all("TxtRejCode").value=REJ_REASON_CODE; 
	document.all("hdnRejectionCode").value=REJ_REASON_CODE; 
	document.all("TxtRemarks").value=REMARKS; 	
	document.all("cmdSave").disabled="disabled";

	document.all("hdnInstructionCode").value=INST_CODE;
	document.all("txtQuantity").value=Quantity;
	document.all("txtISIN").value=ISIN;
	
	
	if(EXECUTION_DATE!="" )
		document.all("txtExecutionDate").value=EXECUTION_DATE;
	else
		document.all("txtExecutionDate").value="dd/mm/yyyy";
	
	document.all("txtNoOfScript").value=NOOFSCRIPT;
	document.all("txtNoOfCertificates").value=NOOFCERT;
	
	if(STATUS=="Authorized")
	{
	document.all("cmdUpdate").disabled=true;
	document.all("cmdDelete").disabled=false;
	document.all("cmdAuthorized").disabled=true;
	
	}
	else
	{
		document.all("cmdUpdate").disabled=false;
		document.all("cmdDelete").disabled=false;
		document.all("cmdAuthorized").disabled=false;
	}

	if(trim(INST_CODE)=="A")
	{
		document.all("txtNoOfCertificates").disabled=false;
	}
	else
	{
		document.all("txtNoOfCertificates").disabled=true;
	}	
	
}




</script>

<font size="1">
<TABLE BORDER="1" width="100%" class="XMLgridRow">
<thead ALIGN="CENTER" BGCOLOR="SILVER">
<tr>
<td>ID</td>
<td>Client ID</td>     
<td>INSTRUCTION</td>
<td>Slip Series/No</td>
<TD>ISIN</TD>
<!--<TD>ISIN Description</TD>-->
<TD>Quantity</TD>
<TD>Entry By <br/>Entry On</TD>
<TD>Last Modify By <br/>Last Modify On</TD>
<TD>Authorised By <br/>Authorised On</TD>
<TD>Release</TD>
</tr>
</thead>

<TBODY>
<xsl:for-each select="NewDataSet/Counter_Rejection">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue
(
	'<xsl:value-of select="COUNTER_REJECTION_ID"/>',
	'<xsl:value-of select="CLIENT_ID"/>',
	'<xsl:value-of select="INST_DISCRPTION"/>',
	'<xsl:value-of select="SLIP_SERIES"/>',
	'<xsl:value-of select="SLIP_NO"/>',
	'<xsl:value-of select="ENTRY_ON"/>',
	'<xsl:value-of select="ENTRY_BY"/>',
	'<xsl:value-of select="REJ_REASON_CODE"/>',
	'<xsl:value-of select="INST_CODE"/>',
	'<xsl:value-of select="STATUS"/>',
	'<xsl:value-of select="REMARKS"/>',
	'<xsl:value-of select="ISIN"/>',
	'<xsl:value-of select="QUANTITY"/>', 
	'<xsl:value-of select="NOOFCERT"/>',
	'<xsl:value-of select="NOOFSCRIPT"/>',
	'<xsl:value-of select="EXECUTION_DATE"/>' 
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;



</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="COUNTER_REJECTION_ID"/>  </TD>
<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
<TD><xsl:value-of select="INST_DISCRPTION"/>  </TD>
<TD><xsl:value-of select="SLIP_SERIES"/>/ <xsl:value-of select="SLIP_NO"/>  </TD>
<TD><xsl:value-of select="ISIN"/>  </TD>
<!--<TD><xsl:value-of select="ISIN_SHORT_NAME"/>  </TD>-->
<TD><xsl:value-of select="QUANTITY"/>  </TD>
<TD><xsl:value-of select="ENTRY_BY"/><BR/><xsl:value-of select="ENTRY_ON"/>  </TD>
<TD><xsl:value-of select="LAST_MODIFIED_BY"/><BR/><xsl:value-of select="LAST_MODIFIED_ON"/>  </TD>
<TD><xsl:value-of select="AUTHORISED_BY"/> <BR/><xsl:value-of select="AUTHORISED_ON"/>  </TD>
<TD>
<xsl:if test="(CAN_RELEASE ='Y')">
	<input type="checkBox" >
		<xsl:attribute name="id">chkRelease</xsl:attribute>
		<xsl:attribute name="name">chkRelease</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="COUNTER_REJECTION_ID"/></xsl:attribute>
	</input>
</xsl:if>
</TD>
<!--<TD><xsl:value-of select="Description"/>  </TD>-->
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<!--<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
-->
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>

</font>
</xsl:template>
</xsl:stylesheet>

  
  
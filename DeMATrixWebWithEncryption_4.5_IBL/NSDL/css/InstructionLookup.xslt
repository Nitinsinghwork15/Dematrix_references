<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() {
	lastRowSelected = null; 
    window.returnValue =  null;	 
    return false;    
} 
function setReturnValue(InstID,InstCode,boStatus,LastModified,CanModify,CanRelease,HAS_WARNINGS,SLIP_SERIES,SLIP_No)
{ 	
	retVal.InstID = InstID;	
	retVal.LastModified = LastModified;		
	retVal.InstructionType = InstCode	
	//alert(InstCode);
	document.all("hdnSlipSeries").value  = SLIP_SERIES ;	
	document.all("hdnSlipNo").value  = SLIP_No ;
	

	//HAS_WARNINGS
	document.all("hdnHasWarnings").value   = HAS_WARNINGS ;
	//alert("hdnHasWarnings"+ document.all("hdnHasWarnings").value  );
	document.all("hdnInstId").value  = InstID ;
	//alert("hdnInstId"+document.all("hdnInstId").value  );

	try{
	if (CanModify=='Y')	
		document.all("cmdModify").disabled  = false ;	
	else 			
		document.all("cmdModify").disabled  = true ;	
	}catch(e){}
	try{
	document.all("cmdView").disabled  = false ;		
	}catch(e){}					
	document.all("hdnInstructionCode").value = InstCode;	
	document.all("hdnSelectedItem").value  = InstID ;	
	document.all ("hdnLastModifiedOn").value = LastModified;			
	try{
	if(CanRelease == 'Y')
		document.all("cmdRelease").disabled  = false ;		
	else
		document.all("cmdRelease").disabled  = true ;		
	}catch(e){}
	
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
function chkStatus_onClick(BoStatus,mCtrl)
{
	//alert(BoStatus);
	
	if(mCtrl.checked == true)
	{
		if(BoStatus == "1001")
		{
			//alert("This instruction will go for first authorisation.");
		}
		if(BoStatus == "1011")
		{
			//alert("This instruction will go for second authorisation.");
		}
	}
	
}
</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TD><TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
	<TR ALIGN="CENTER" BGCOLOR="SILVER"><TD>Internal Ref No</TD><TD>Slip No/SrNo.</TD><TD>CLIENT ID</TD><TD ROWSPAN="2">Target Details</TD><TD>ISIN</TD><TD>QUANTITY</TD></TR>
	<TR ALIGN="Left" BGCOLOR="SILVER"><TD >Instruction No</TD><TD>Exec Date</TD><TD>Client Name</TD> <TD>Company Name</TD> <TD>Valuation</TD></TR>
	<TR ALIGN="left" BGCOLOR="SILVER"><TD colspan="1">BO STATUS</TD><TD colspan="50" > Audit Trail Details</TD></TR>
	</TABLE>
	
</TD>
<TD>Release<br/>
<input type="checkBox" >
	<xsl:attribute name="id">chkStatusALL</xsl:attribute>
	<xsl:attribute name="name">chkStatusALL</xsl:attribute>
	<xsl:attribute name="value">ALL</xsl:attribute>
	<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
	</input>
</TD>
</TR>
</THEAD>
<TBODY>                    
<tr>
<td colspan="10">
<div id="div1" style="OVERFLOW: auto; HEIGHT: 210px">
<Table border="1" cellspacing="0" cellpadding="0" bordercolor="blue">
<xsl:for-each select="NewDataSet/INSTRUCTIONS">
 <script> RecordCount = RecordCount + 1; </script>
<!--<TR class="XMLgridRow">-->
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute> 
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>

<xsl:attribute name="style">
<xsl:if test="BO_STATUS = 1001 or BO_STATUS = 1006" >
	<xsl:if test="SECOND_AUTH_REQUIRED = 'Y'" >				
		cursor:hand; color:red
	</xsl:if>
	<xsl:if test="SECOND_AUTH_REQUIRED != 'Y'" >				
		cursor:hand;
	</xsl:if>
</xsl:if>	
</xsl:attribute>

<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY" />',
'<xsl:value-of select="CAN_RELEASE" />',
'<xsl:value-of select="HAS_WARNINGS" />',
'<xsl:value-of select="SLIP_SERIES"/>',
'<xsl:value-of select="SLIP_NO" />'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY" />',
'<xsl:value-of select="CAN_RELEASE" />',
'<xsl:value-of select="HAS_WARNINGS" />',
'<xsl:value-of select="SLIP_SERIES"/>',
'<xsl:value-of select="SLIP_NO" />'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>
<font size="1">
<TD>	

		<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
		<xsl:attribute name="style">
		<xsl:if test="BO_STATUS = 1001 or BO_STATUS = 1006" >
			<xsl:if test="SECOND_AUTH_REQUIRED = 'Y'" >				
					<xsl:if test="INST_CODE != 'A' ">		
						<xsl:if test="INST_CODE != 'B'">
							<xsl:if test="INST_CODE != 'W'">
							cursor:hand; color:red
							</xsl:if>
						</xsl:if>
					</xsl:if>
			</xsl:if>
			<xsl:if test="SECOND_AUTH_REQUIRED != 'Y'" >				
				cursor:hand;
			</xsl:if>
		</xsl:if>	
		
		<xsl:if test="BO_STATUS = 1011" >
					<xsl:if test="INST_CODE != 'A' ">		
						<xsl:if test="INST_CODE != 'B'">
							<xsl:if test="INST_CODE != 'W'">
							cursor:hand; color:red
							</xsl:if>
						</xsl:if>
					</xsl:if>
		</xsl:if>
		</xsl:attribute>
		
		<TR> 
		   <TD name="InstId" ><xsl:value-of select="INST_ID" /></TD>
		   <TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" />/<xsl:value-of select="SLIP_SR_NO" /></TD>
		   <TD name="ClientId" ><xsl:value-of select="CLIENT_ID" /></TD>
		   <TD name="TARGET DETAILS" rowspan="2"><xsl:value-of select="OTHER_DETAILS" /></TD>
		   <TD name="Isin" ><xsl:value-of select="ISIN" /></TD>
		   <TD align="right"><xsl:value-of select="QUANTITY" /></TD>
		</TR>
		<TR>
			<TD name="InstNo" ><xsl:value-of select="INSTRUCTION_NO" />.</TD>
			<TD align="right"  name="ExecDate"><xsl:value-of select="EXECUTION_DATE1" /></TD>
			<TD name="ClientId"><xsl:value-of select="FIRST_HOLDER_NAME" /></TD>
			<!--<TD></TD>-->
			<TD  width="10%"><xsl:value-of select="ISIN_NAME" /></TD>
			<TD align="right" name="Valuation">Rs.:<xsl:value-of select="VALUATION" /></TD>
		</TR>
		<TR>
		<TD name="BoStatusDescr" COLSPAN="1"><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>		 
		<TD name="EntryBy" COLSPAN="4">
			<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" width="100%">
			<TR>
			<td width="50%">Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /></td>
			<td width="50%">Autho :<xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/></td>
			<!--<td>Autho 2 :<xsl:value-of select="AUTHORISED_BY2"/> <xsl:value-of select="AUTHORISED_ON2"/></td>-->
			</TR>
			</TABLE>
			</TD>
		</TR>
	</TABLE>
</TD>
<TD align="center" width="55">                  
	  
	<xsl:if test="(CAN_RELEASE ='Y')" > 
	<input type="checkBox">
	<xsl:attribute name="id">chkStatus</xsl:attribute>
	<xsl:attribute name="name">chkStatus</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
	<xsl:attribute name="onclick">
			chkStatus_onClick('<xsl:value-of select="BO_STATUS" />',this);
	
	</xsl:attribute>

	</input>
	</xsl:if>
</TD>
</font>
</TR>
</xsl:for-each>
</Table>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
</div>
</td>        
</tr>           
</TBODY>
</TABLE>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  

  
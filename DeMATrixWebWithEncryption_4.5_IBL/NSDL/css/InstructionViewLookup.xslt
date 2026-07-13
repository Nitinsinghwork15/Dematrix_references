<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var SeriesFlag=false;
var SlipNoFlag=false;
var URL="";

function window_cancel() {
	lastRowSelected = null; i
    window.returnValue =  null;	 
    return false;    
} 
//function setReturnValue(InstID,InstCode,boStatus,LastModified,CanModify,SLIP_SERIES,SLIP_No,EXECUTION_DATE1,HAS_WARNINGS)
function setReturnValue(InstID,InstCode,boStatus,LastModified,CanModify,CanRelease,HAS_WARNINGS,SLIP_SERIES,SLIP_No,EXECUTION_DATE1)
{ 	
	
	retVal.InstID = InstID;	
	retVal.LastModified = LastModified;		
	retVal.InstructionType = InstCode;	
	//alert(InstCode);
	
	//alert(222);
	document.all("hdnSlipSeries").value  = SLIP_SERIES ;	
	document.all("hdnSlipNo").value  = SLIP_No ;	
	document.all("hdnBoStatusForSlip").value  = boStatus ;
	document.all("hdnExecDate").value  = EXECUTION_DATE1 ;
	
	//HAS_WARNINGS
	
	
	document.all("hdnHasWarnings").value   = HAS_WARNINGS ;
	//alert("hdnHasWarnings"+ document.all("hdnHasWarnings").value  );
	document.all("hdnInstId").value  = InstID ;
	//alert("hdnInstId"+document.all("hdnInstId").value  );
	
	if(SeriesFlag == true)
	{
		
		if(SlipNoFlag == true) 
		{
			
			return;
		}
		
	}
	
	//alert("hdnExecDate: "+document.all("hdnExecDate").value );
	//alert("SLIP_No: "+SLIP_No);
	//alert("SLIP No on Form: "+document.all("txtSlipNoFrm").value);
	
	if(SLIP_No == document.all("txtSlipNoFrm").value)
	{
		SlipNoFlag=true;
	}
	
	//alert("SLIP_SERIES: "+SLIP_SERIES);
	//alert("SLIP Series Form: "+document.all("txtSlipSeris").value);
	if(SLIP_SERIES == document.all("txtSlipSeris").value)
	{
		SeriesFlag=true;
		
	}
	
	//alert("Series Flag:"+ SeriesFlag);
	//alert("No Flag:"+ SlipNoFlag);
	
	//var SlipNoFlag=false;
	var hdnMode="";
	hdnMode=document.all("hdnSlipOpMode").value
	
	// putting this code temporary
	//start
	//alert("1: "+document.all("hdnSlipOpMode").value);
	//alert(InstCode);
		if( InstCode == "Q")
		{
			getScannedSlip(InstCode,SLIP_SERIES,SLIP_No);
			document.all("hdnSlipOpMode").value = "temp_val";
			// alert("j1");
		}
	//end
	//alert("2: "+document.all("hdnSlipOpMode").value);
	if(document.all("hdnSlipOpMode").value == "Slip")
	{
		//alert("j2");
		
		document.all("cmdView").style.display="none";  
		document.all("cmdModify").style.display="none";  
		//alert("inside getScannedSlip");
		document.all("pnlFilter").style.display="none"
		document.all("cmdToggleFilter").value = "+";
		document.all("divResult").style.height="280";
		//alert("InstCode:"+InstCode);
		//alert("SLIP_SERIES:"+SLIP_SERIES);
		//alert("SLIP_No:"+SLIP_No);
		
		//commneted on 20-feb
		
		getScannedSlip(InstCode,SLIP_SERIES,SLIP_No);
		//getScannedSlip(InstCode,SLIP_SERIES,SLIP_No,EXECUTION_DATE);
	}
	
	//End 20-feb
		
	try{
	if(CanModify=='Y')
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

</script>



<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TD><TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
	<TR ALIGN="Left" BGCOLOR="SILVER"><TD>Internal Ref No</TD><TD>Slip No/SrNo.</TD><TD>CLIENT ID</TD><TD ROWSPAN="2" WIDTH="47%">Target Details</TD><TD>ISIN</TD><TD>QUANTITY</TD><TD>ORDERED QUANTITY</TD></TR>
	<TR ALIGN="Left" BGCOLOR="SILVER"><TD >Instruction No</TD><TD>Exec Date</TD><TD>Client Name</TD> <TD>Company Name</TD> <TD colspan="2">Valuation</TD></TR>
	<TR ALIGN="left" BGCOLOR="SILVER"><TD colspan="2">BO STATUS</TD><TD colspan="50" > Audit Trail Details</TD></TR>
	</TABLE>
	
</TD>
<!--<TD>RELEASE<br/>
<input type="checkBox" >
	<xsl:attribute name="id">chkStatusALL</xsl:attribute>
	<xsl:attribute name="name">chkStatusALL</xsl:attribute>
	<xsl:attribute name="value">ALL</xsl:attribute>
	<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
	</input>
</TD>-->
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
'<xsl:value-of select="SLIP_NO" />');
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
		   <TD name="InstId" colspan="1"><xsl:value-of select="INST_ID" /></TD>
		   <TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" />/<xsl:value-of select="SLIP_SR_NO" /></TD>
		   <TD name="ClientId" ><xsl:value-of select="CLIENT_ID" /></TD>
		   <TD name="TARGET DETAILS" rowspan="2"><xsl:value-of select="OTHER_DETAILS" /></TD>
		   <TD name="Isin" ><xsl:value-of select="ISIN" /></TD>
		   <TD align="right" ><xsl:value-of select="QUANTITY" /></TD>
		   <TD align="right"><xsl:value-of select="QUANTITY_ORDERED" /></TD>
		</TR>
		<TR>
			<TD name="InstNo" ><xsl:value-of select="INSTRUCTION_NO" />.</TD>
			<TD align="right"  name="ExecDate"><xsl:value-of select="EXECUTION_DATE1" /></TD>
			<TD name="ClientId"><xsl:value-of select="FIRST_HOLDER_NAME" /></TD>
			<!--<TD></TD>-->
			<TD  width="15%"><xsl:value-of select="ISIN_NAME" /></TD>
			<TD align="right" colspan="2" name="Valuation">Rs.:<xsl:value-of select="VALUATION" /></TD>
		</TR>
		<TR>
		<TD name="BoStatusDescr" COLSPAN="2">
			<xsl:value-of select="BO_STATUS_DESCRIPTION" />
			<xsl:if test="(BO_STATUS = 1013) or (BO_STATUS = 1006 and DPM_REASON_CODE1 != 0 )" >
					<input type="checkBox" style="display:none" >
						<xsl:attribute name="id">chk_Rejections<xsl:value-of select="INST_ID" /></xsl:attribute>
						<xsl:attribute name="name">chk_Rejections<xsl:value-of select="INST_ID" /></xsl:attribute>
						<xsl:attribute name="VALUE"><xsl:value-of select="DPM_REASON_CODE1" />~<xsl:value-of select="DPM_REASON_CODE2" />~<xsl:value-of select="DPM_REASON_CODE3" />~<xsl:value-of select="DPM_REASON_CODE4" /></xsl:attribute>
					</input>
						
					<input type="button" value="Reasons" class="inputbutton">
						<xsl:attribute name="onclick">GetReasons('<xsl:value-of select="INST_CODE" />','<xsl:value-of select="REJ_REASON_CODE" />','<xsl:value-of select="INST_ID" />');</xsl:attribute>
					</input>
			</xsl:if>	
		</TD>		
		<TD name="EntryBy" COLSPAN="5">
			<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" width="100%">
			<TR>
			<td width="50%">Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /></td>
			<td width="50%" >Autho :<xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/>
			Autho 2 :<xsl:value-of select="AUTHORISED_BY2"/> <xsl:value-of select="AUTHORISED_ON2"/></td>
			</TR>
			</TABLE>
			</TD>
		</TR>
	</TABLE>
</TD>
<!--
<TD align="center" width="72">                  
	  
	<xsl:if test="(CAN_RELEASE ='Y')" > 
	<input type="checkBox" >
	<xsl:attribute name="id">chkStatus</xsl:attribute>
	<xsl:attribute name="name">chkStatus</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
	</input>
	</xsl:if>
</TD>
-->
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

</xsl:template>
</xsl:stylesheet>

  
<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:key name="SLIP_NO_Key" match="INSTRUCTIONS" use="concat(SLIP_NO, SLIP_SERIES,  CLIENT_ID, TARGET_CLIENT, SETTLEMENT_DETAILS, EXECUTION_DATE1)"/>
<xsl:template match="/">
<HTML>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var SeriesFlag=false;
var SlipNoFlag=false;

function window_cancel() {
	lastRowSelected = null; i
    window.returnValue =  null;	 
    return false;    
} 
//function setReturnValue(InstID,InstCode,boStatus,LastModified,CanModify,SLIP_SERIES,SLIP_No,EXECUTION_DATE1,HAS_WARNINGS)
function setReturnValue(CLIENT_ID,InstID,InstCode,boStatus,LastModified,CanModify,CanRelease,HAS_WARNINGS,SLIP_SERIES,SLIP_No,EXECUTION_DATE1,ClientId)
{ 	
	document.all("hdnClientId").value=CLIENT_ID;
	retVal.InstID = InstID;	
	retVal.LastModified = LastModified;		
	retVal.InstructionType = InstCode;	
	//document.all("hdnClientId").value = ClientId;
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
	//alert("SLIP Series Form: "+document.all("txtSlipSeries").value);
	if(SLIP_SERIES == document.all("txtSlipSeries").value)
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
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<xsl:apply-templates select="NewDataSet" mode="grp_SLIP_NO"/>
<script>

if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</BODY>
</HTML>
</xsl:template>

<xsl:template match="NewDataSet" mode="grp_SLIP_NO">

<font size="1">

<TABLE BORDER="1" WIDTH="100%" bordercolor="black" frame="box" cellspacing="0" cellpadding="0"> 


<xsl:for-each select="INSTRUCTIONS[count(. | key('SLIP_NO_Key', concat(SLIP_NO, SLIP_SERIES,  CLIENT_ID, TARGET_CLIENT, SETTLEMENT_DETAILS, EXECUTION_DATE1))[1])=1]">
<THEAD ALIGN="CENTER" >
<TR >
	
	<TD  BGCOLOR="SILVER" width="10%">Slip No</TD>
	<TD ><xsl:value-of select="SLIP_SERIES" /> <br/> <xsl:value-of select="SLIP_NO" /></TD>
	<TD BGCOLOR="SILVER">CLIENT ID</TD>
	 <TD name="ClientId"   colspan = "3">
				<u><xsl:value-of select="CLIENT_ID" /></u>&#160;
				<xsl:value-of select="FIRST_HOLDER_NAME" />
			</TD>
	<TD  BGCOLOR="SILVER">Exec Date</TD>
	<TD name="ExecDate"  colspan = "1"><xsl:value-of select="EXECUTION_DATE1" /></TD>
</TR>

<tr>
	<TD id="TdTargetClient"  BGCOLOR="SILVER">Target client</TD>
	 <TD name="TARGET_CLIENT" colspan="5">
				<xsl:choose>
					<xsl:when test="INST_CODE[. = 'A' or . = 'B' or . = 'W' or . = 'C']">
					<script>document.all("TdTargetClient").innerText='';</script>
					</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="TARGET_CLIENT" />
				</xsl:otherwise>
				</xsl:choose>
		   </TD>
	
	<TD id="tdSettlement"  BGCOLOR="SILVER" >Settlement</TD>
	
<TD name="SETTLEMENT_DETAILS" >
				<xsl:choose>
					<xsl:when test="INST_CODE[. = 'A' or . = 'B' or . = 'W']">
					<xsl:value-of select="OTHER_DETAILS" />
					<script>document.all("tdSettlement").innerText='Other Details';</script>
					</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="SETTLEMENT_DETAILS" />
				</xsl:otherwise>
				</xsl:choose>
		   </TD>
	
</tr>

<tr BGCOLOR="SILVER">
<td>Inst Id. <br/> Inst No.</td>
<td >Sr. No</td>
<TD>ISIN</TD>
<TD>COMPANY NAME</TD>
<TD>Quantity</TD>

<TD id="TdValuation">Valuation</TD>
<TD>Slip Value</TD>
<td>Status</td>
<td>Audit Trail Details</td>
</tr>
</THEAD>
<TBODY>                    
<xsl:for-each select="key('SLIP_NO_Key', concat(SLIP_NO, SLIP_SERIES,  CLIENT_ID, TARGET_CLIENT, SETTLEMENT_DETAILS, EXECUTION_DATE1))">
            <xsl:sort select="SORT_INST_ID"/>
 <script> RecordCount = RecordCount + 1; </script>
<TR >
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
setReturnValue('<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="INST_ID" />','<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY" />',
'<xsl:value-of select="CAN_RELEASE" />',
'<xsl:value-of select="HAS_WARNINGS" />',
'<xsl:value-of select="SLIP_SERIES" />',
'<xsl:value-of select="SLIP_NO" />',
'<xsl:value-of select="EXECUTION_DATE1" />',
'<xsl:value-of select="CLIENT_ID" />'
);
if(lastRowSelected != null)
lastRowSelected.bgColor="";
this.className="XMLgridRow" ;
lastRowSelected = this; 
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY" />',
'<xsl:value-of select="CAN_RELEASE" />',
'<xsl:value-of select="HAS_WARNINGS" />',
'<xsl:value-of select="SLIP_SERIES" />',
'<xsl:value-of select="SLIP_NO" />',
'<xsl:value-of select="EXECUTION_DATE1" />',
'<xsl:value-of select="CLIENT_ID" />'
);
if(lastRowSelected != null)
lastRowSelected.bgColor="";
this.className="XMLgridRow" ;
lastRowSelected = this;
window.close();
</xsl:attribute>
		
	<xsl:attribute name="style">
		cursor:hand;
		<xsl:if test="BO_STATUS = 1001 or BO_STATUS = 1006" >
			<xsl:if test="SECOND_AUTH_REQUIRED = 'Y'" >				
				cursor:hand; color:red
			</xsl:if>
			<xsl:if test="SECOND_AUTH_REQUIRED != 'Y'" >				
				cursor:hand;
			</xsl:if>
		</xsl:if>	
		</xsl:attribute>
			
		   <TD name="InstId" ><xsl:value-of select="INST_ID" /><br/><xsl:value-of select="INSTRUCTION_NO" /></TD>
		   <td><xsl:value-of select="SLIP_SR_NO" /> </td>
		   <TD name="Isin" >
				<u><xsl:value-of select="ISIN" /></u> 
			</TD>
			<TD>
				<xsl:value-of select="ISIN_NAME" />
			</TD>
		   <TD  ><xsl:value-of select="QUANTITY" /></TD>
		   <TD name="Valuation" >
				<xsl:choose>
					<xsl:when test="INST_CODE[. = 'A' or . = 'B' or . = 'W']">
					<script>document.all("TdValuation").innerText='';</script>
					</xsl:when>
				<xsl:otherwise>
					Rs.:<xsl:value-of select="VALUATION" />
				</xsl:otherwise>
				</xsl:choose>
		   </TD>
		   <TD align="right" name="Slip Value">Rs.:<xsl:value-of select="SLIP_VALUATION" /></TD>
		   <TD name="BoStatusDescr" >
			<xsl:value-of select="BO_STATUS_DESCRIPTION" /> <br/>
			<xsl:if test="(BO_STATUS = 1013) or (BO_STATUS = 1006 and CDAS_REJ_REASON_CODE1 != 0)" >
				
					<input type="checkBox" style="display:none" >
						<xsl:attribute name="id">chk_Rejections<xsl:value-of select="INST_ID" /></xsl:attribute>
						<xsl:attribute name="name">chk_Rejections<xsl:value-of select="INST_ID" /></xsl:attribute>
						<xsl:attribute name="VALUE"><xsl:value-of select="CDAS_REJ_REASON_CODE1" />~<xsl:value-of select="CDAS_REJ_REASON_CODE2" />~<xsl:value-of select="CDAS_REJ_REASON_CODE3" />~<xsl:value-of select="CDAS_REJ_REASON_CODE4" /></xsl:attribute>
					</input>
						
					<input type="button" value="Reasons" class="inputbutton">
						<xsl:attribute name="onclick">GetReasons('<xsl:value-of select="INST_CODE" />','<xsl:value-of select="REJ_REASON_CODE" />','<xsl:value-of select="INST_ID" />');</xsl:attribute>
					</input>
			</xsl:if>	
			
			
				
				</TD>	
		   <TD name="EntryBy" >
				<TABLE BORDER="0"  width="100%">
					<TR>
						<td>Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /></td>
					</TR>	
					<TR>
						<td>Autho1:<xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/><br/></td>
					</TR>
					<TR>					
						<td>Autho2:<xsl:value-of select="AUTHORISED_BY2"/> <xsl:value-of select="AUTHORISED_ON2"/></td>
					</TR>					
				</TABLE>
				
			</TD>
		   
		   
		   
		   
		   
		   
		   
		   <!--
		   
		   <TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" /><br/><xsl:value-of select="SLIP_SR_NO" /></TD>
		   <TD name="ClientId" >
				<xsl:value-of select="CLIENT_ID" /><BR/>
				<xsl:value-of select="FIRST_HOLDER_NAME" />
			</TD>
		  
		   
		   <TD name="Isin" >
				<xsl:value-of select="ISIN" /> <BR/>
				<xsl:value-of select="ISIN_NAME" />
			</TD>
		   <TD  ><xsl:value-of select="QUANTITY" /></TD>
			<TD name="ExecDate" ><xsl:value-of select="EXECUTION_DATE1" /></TD>
			  
			
			<xsl:if test="(BO_STATUS = 1013) or (BO_STATUS = 1006) or (DPM_REASON_CODE1 != -1)" >
				
					<input type="checkBox" style="display:none" >
						<xsl:attribute name="id">chk_Rejections<xsl:value-of select="INST_ID" /></xsl:attribute>
						<xsl:attribute name="name">chk_Rejections<xsl:value-of select="INST_ID" /></xsl:attribute>
						<xsl:attribute name="VALUE"><xsl:value-of select="CDAS_REJ_REASON_CODE1" />~<xsl:value-of select="CDAS_REJ_REASON_CODE2" />~<xsl:value-of select="CDAS_REJ_REASON_CODE3" />~<xsl:value-of select="CDAS_REJ_REASON_CODE4" /></xsl:attribute>
					</input>
						
					<input type="button" value="Reasons" class="inputbutton">
						<xsl:attribute name="onclick">GetReasons('<xsl:value-of select="INST_CODE" />','<xsl:value-of select="REJ_REASON_CODE" />','<xsl:value-of select="INST_ID" />');</xsl:attribute>
					</input>
			</xsl:if>	
			
			
				
				</TD>		 
			-->
		


</TR>
</xsl:for-each>



</TBODY>
</xsl:for-each>
</TABLE>


</font>


</xsl:template>
</xsl:stylesheet>

  
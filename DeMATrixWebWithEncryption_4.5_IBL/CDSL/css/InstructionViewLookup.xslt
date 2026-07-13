<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var lastInstIdSelected = null;
var SeriesFlag=false;
var SlipNoFlag=false;
var InstCode = "";
function window_cancel() {
	lastRowSelected = null; 
    window.returnValue =  null;	 
    return false;    
} 
//function setReturnValue(InstID,InstCode,boStatus,LastModified,CanModify,OtherDtls,SLIP_SERIES,SLIP_No,EXECUTION_DATE1)
function setReturnValue(CLIENT_ID,InstID,InstCode,boStatus,LastModified,CanModify,OtherDtls,SLIP_SERIES,SLIP_No,HasWarnings)
{ 	
	document.all("hdnClientId").value=CLIENT_ID;
	
	if(lastInstIdSelected != null)
	{
		document.all(lastInstIdSelected + "_1").style.backgroundColor = "#aabbcc";
		document.all(lastInstIdSelected + "_2").style.backgroundColor = "#aabbcc";
		document.all(lastInstIdSelected + "_3").style.backgroundColor = "#aabbcc";
	}
	
	document.all(InstID+ "_1").style.backgroundColor = "ButtonFace";
	document.all(InstID+ "_2").style.backgroundColor = "ButtonFace";
	document.all(InstID+ "_3").style.backgroundColor = "ButtonFace";
	lastInstIdSelected = InstID;
	
	retVal.InstID = InstID;	
	retVal.LastModified = LastModified;		
	retVal.InstructionType = InstCode;	
	
	
	//alert("HasWarning: "+HasWarnings); 
	
	document.all("hdnHasWarnings").value   = HasWarnings ;
	document.all("hdnInstId").value  = InstID ;
	
	
	//added by jigar on 06-feb
	
	//alert("inside XSLT");
	//alert("EXECUTION_DATE1: "+EXECUTION_DATE1);
	
	//alert("inside CDSL XSLT");
	document.all("hdnSlipSeries").value  = SLIP_SERIES ;	
	document.all("hdnSlipNo").value  = SLIP_No ;	
	document.all("hdnBoStatusForSlip").value  = boStatus ;
	
	//document.all("hdnExecDate").value  = EXECUTION_DATE1 ;
	//Added this part in onClick...
	// xls:value-of select="EXECUTION_DATE1"
	
	if(SeriesFlag == true)
	{		
		if(SlipNoFlag == true) 
		{
			
			return;
		}		
	}
	
	//alert("hdnExecDate: "+document.all("hdnExecDate").value );
	//alert("SLIP_No: "+SLIP_No);
	//alert("SLIP No Form: "+document.all("txtSlipNoFrm").value);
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
	
	
	//alert("SlipMode"+document.all("hdnSlipOpMode").value );
	//alert("calling getScannedSlip from XSLT");
	if(document.all("hdnSlipOpMode").value == "Slip")
	{
		document.all("cmdView").style.display="none";  
		document.all("cmdModify").style.display="none";  
		//alert("inside getScannedSlip");
		document.all("pnlFilter").style.display="none"
		document.all("cmdToggleFilter").value = "+";
		document.all("divResult").style.height="280";
		getScannedSlip(InstCode,SLIP_SERIES,SLIP_No);
	}
	
	
	
	//alert("boStatus"+document.all("hdnBoStatusForSlip").value );
	
	//end	
		
		
	//alert(InstCode);
	//if ((boStatus =='1001' || boStatus == '1006' || boStatus == '1011'|| (boStatus == '51' &amp;&amp; InstCode == 'A')))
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
	//alert("hidden Inst Code: "+ document.all("hdnInstructionCode").value );
	//alert("inst code: "+InstCode);
	document.all("hdnSelectedItem").value  = InstID ;	
	document.all ("hdnLastModifiedOn").value = LastModified;			
	
	InstCode  = document.all("lstInstructionCode").value ;
	
	if(InstCode == "K" || InstCode == "O" || InstCode == "L" || InstCode == "Q" )
	{
		document.all("cmdView").style.display="none";  
		document.all("cmdModify").style.display="none";  
	}
					
	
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


<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
<!--<THEAD ALIGN="CENTER" BGCOLOR="SILVER">-->

<TR ALIGN="CENTER" BGCOLOR="SILVER"><TD width="10%">Internal Ref No.</TD><TD>Slip No/SrNo.</TD><TD>CLIENT ID</TD><TD ROWSPAN="2">Target Details</TD><TD>ISIN</TD><TD>QUANTITY</TD></TR>
<TR ALIGN="Left" BGCOLOR="SILVER"><TD >Instruction No</TD><TD>Exec Date</TD><TD>Client Name</TD> <TD>Company Name</TD> 
<TD>Valuation</TD><TD>Slip Value</TD></TR>
<TR ALIGN="left" BGCOLOR="SILVER"><TD colspan="1">BO STATUS</TD><TD colspan="5" >Audit Trail Details </TD></TR>


<!--<TR>
 <TD><TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
	</TABLE>
	
</TD> 
</TR>

</THEAD>
<TBODY> 
<tr colspan="9">
<td>-->
<!--<div id="div1" WIDTH="100%" style="HEIGHT: 210px">-->
<!--<SPAN name="spnDetails">-->
                 
<xsl:for-each select="NewDataSet/INSTRUCTIONS">
<script> RecordCount = RecordCount + 1; </script>
<SPAN style="CURSOR: hand; BACKGROUND-COLOR: #aabbcc" valign="top" >

<xsl:attribute name="onmouseover"></xsl:attribute> 
<xsl:attribute name="onmouseout"></xsl:attribute>

<!--<xsl:attribute name="style">
<xsl:if test="BO_STATUS = 1001 or BO_STATUS = 1006" >
	<xsl:if test="SECOND_AUTH_REQUIRED = 'Y'" >				
		cursor:hand; color:red
	</xsl:if>
	<xsl:if test="SECOND_AUTH_REQUIRED != 'Y'" >				
		cursor:hand;
	</xsl:if>
</xsl:if>	
</xsl:attribute>-->

<xsl:attribute name="id"><xsl:value-of select="INST_ID" /></xsl:attribute> 
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY" />',
'<xsl:value-of select="OTHER_DETAILS" />',
'<xsl:value-of select="SLIP_SERIES"/>',
'<xsl:value-of select="SLIP_NO" />',
'<xsl:value-of select="HAS_WARNINGS" />'

);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY" />',
'<xsl:value-of select="OTHER_DETAILS" />'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>
<font size="2">


<!--<TD>
	<SPAN BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">-->
		<TR > 
			<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_1</xsl:attribute> 
			<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute> 
		   <TD name="InstId" ><xsl:value-of select="INST_ID" /></TD>
		   <TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" />/<xsl:value-of select="SLIP_SR_NO" /></TD>
		   <TD name="ClientId" ><xsl:value-of select="CLIENT_ID" /></TD>
		   <TD name="TARGET DETAILS" rowspan="2"><xsl:value-of select="OTHER_DETAILS" /></TD>
		   <TD name="Isin" ><xsl:value-of select="ISIN" /></TD>
		   <TD align="right"><xsl:value-of select="QUANTITY" /></TD>
		</TR>
		<TR > 
			<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_2</xsl:attribute> 
			<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute> 
			<TD name="InstNo" ><xsl:value-of select="INSTRUCTION_NO" /></TD>
			<TD align="right"  name="ExecDate"><xsl:value-of select="EXECUTION_DATE1" /></TD>
			<TD name="ClientId"><xsl:value-of select="FIRST_HOLDER_NAME" /></TD>
			<!--<TD></TD>-->
			<TD  width="10%"><xsl:value-of select="ISIN_NAME" /></TD>
			<TD align="right" name="Valuation">Rs.:<xsl:value-of select="VALUATION" /></TD>
			<TD align="right" name="Slip Value">Rs.:<xsl:value-of select="SLIP_VALUATION" /></TD>
		</TR>
		<TR > 
			<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_3</xsl:attribute> 
			<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute> 
			<TD name="BoStatusDescr" COLSPAN="1">
				<xsl:value-of select="BO_STATUS_DESCRIPTION" />
				<xsl:if test="(BO_STATUS = 1013) or (BO_STATUS = 1006 and CDAS_REJ_REASON_CODE1 != 0)" >
						<input type="checkBox" style="display:none" >
							<xsl:attribute name="id">chk_Rejections<xsl:value-of select="INST_ID"/></xsl:attribute>
							<xsl:attribute name="name">chk_Rejections<xsl:value-of select="INST_ID"/></xsl:attribute>
							<xsl:attribute name="VALUE"><xsl:value-of select="CDAS_REJ_REASON_CODE1" />~<xsl:value-of select="CDAS_REJ_REASON_CODE2" />~<xsl:value-of select="CDAS_REJ_REASON_CODE3" />~<xsl:value-of select="CDAS_REJ_REASON_CODE4" /></xsl:attribute>
						</input>
							
						<input type="button" value="Reasons" class="inputbutton">
							<xsl:attribute name="onclick">GetReasons('<xsl:value-of select="INST_CODE" />','<xsl:value-of select="REJ_REASON_CODE" />','<xsl:value-of select="INST_ID" />');</xsl:attribute>
						</input>
				</xsl:if>	
			</TD>		 
			<TD name="EntryBy" COLSPAN="2">Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /></TD>
			<TD >Autho 1 :<xsl:value-of select="AUTHORISED_BY"/>-<xsl:value-of select="AUTHORISED_ON"/></TD>
			<TD COLSPAN="2" >Autho 2 :<xsl:value-of select="AUTHORISED_BY2"/>-<xsl:value-of select="AUTHORISED_ON2"/></TD>
		</TR>
		<TR >
			<xsl:attribute name="style">BORDER-TOP: black 1px solid</xsl:attribute> 
			<TD colspan="6" style="padding:1px;height:1px;BORDER-TOP: black 1px solid"></TD>
		</TR>
<!--</SPAN>
	</TD>-->
</font>
</SPAN>
</xsl:for-each>
<!--</SPAN>-->
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<!--</div>
</td>        
</tr> 
</TBODY>-->
</TABLE>
</font>
<script>
if(RecordCount == 0)
{
   document.all("ResultSpan").style.display="block";
}
</script>


</xsl:template>
</xsl:stylesheet>
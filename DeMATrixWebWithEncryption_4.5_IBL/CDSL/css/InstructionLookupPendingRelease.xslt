<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RecordCount =0;
var InstCode = "";
var lastInstIdSelected = null;

function window_cancel() {
	lastRowSelected = null; 
    window.returnValue =  null;	
    return false;     
} 
function setReturnValue(CLIENT_ID,InstID,InstCode,boStatus,LastModified,CanModify,CanRelease)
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
	retVal.InstructionType = InstCode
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
		document.all("cmdReleasePending").disabled  = false;		
	else		
		document.all("cmdReleasePending").disabled  = true ;		
	}catch(e){}
	
	InstCode  = document.all("lstInstructionCode").value ;
	//alert(InstCode ); 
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
</HEAD>

<BODY onunload="return window_onunload();">
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
<!--<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
 <TD><TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">-->
	<TR ALIGN="CENTER" BGCOLOR="SILVER">
		<TD>Internal Ref No</TD>
		<TD>Slip No/SrNo.</TD>
		<TD>CLIENT ID</TD>
		<TD ROWSPAN="2">Target Details</TD>
		<TD>ISIN</TD>
		<TD>QUANTITY</TD>
		<TD align="center" rowspan="3" colspan="0">Release
			<input type="checkBox" >
				<xsl:attribute name="id">chkStatusALL</xsl:attribute>
				<xsl:attribute name="name">chkStatusALL</xsl:attribute>
				<xsl:attribute name="value">ALL</xsl:attribute>
				<xsl:attribute name="onclick">SelectAllPendingReleaseCheckBoxes(this.checked)</xsl:attribute>
			</input>
		</TD>
	</TR>
	<TR ALIGN="Left" BGCOLOR="SILVER"><TD >Instruction No</TD><TD>Exec Date</TD><TD>Client Name</TD> <TD>Company Name</TD> <TD>Valuation</TD><TD>Slip Value</TD></TR>
	<TR ALIGN="left" BGCOLOR="SILVER">
		<TD colspan="1">BO STATUS</TD>
		<TD colspan="5" > Audit Trail Details</TD>
	</TR>
	<!--</TABLE>
	
</TD>
<TH>Release
<input type="checkBox" >
	<xsl:attribute name="id">chkStatusALL</xsl:attribute>
	<xsl:attribute name="name">chkStatusALL</xsl:attribute>
	<xsl:attribute name="value">ALL</xsl:attribute>
	<xsl:attribute name="onclick">SelectAllPendingReleaseCheckBoxes(this.checked)</xsl:attribute>
	</input>
</TH>
</TR>
</THEAD>-->

<!--<TBODY>
<tr>
<td colspan="10">
<div id="div1" style="OVERFLOW: auto; HEIGHT: 210px">
	<Table>-->
	<xsl:for-each select="NewDataSet/INSTRUCTIONS">
		<script> RecordCount = RecordCount + 1; </script>
		<SPAN style="CURSOR: hand; BACKGROUND-COLOR: #aabbcc" valign="top" >
		<xsl:attribute name="id"><xsl:value-of select="INST_ID" /></xsl:attribute> 
		<!--<TR class="XMLgridRow" valign="top">-->
		<xsl:attribute name="onmouseover">//this.bgColor="red";
		</xsl:attribute>
		<xsl:attribute name="onmouseout">//this.bgColor="#999900";
		</xsl:attribute>
		<xsl:attribute name="style">cursor:hand
		</xsl:attribute>
		<xsl:attribute name="onclick">
		setReturnValue(
		'<xsl:value-of select="CLIENT_ID" />',
		'<xsl:value-of select="INST_ID" />',
		'<xsl:value-of select="INST_CODE" />',
		'<xsl:value-of select="BO_STATUS" />',
		'<xsl:value-of select="LAST_MODIFIED_ON" />',
		'<xsl:value-of select="CAN_MODIFY"/>',
		'<xsl:value-of select="CAN_RELEASE"/>',
		'<xsl:value-of select="OTHER_DETAILS" />'
		);
		if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow" ;
		objModifyButton = getElementById('cmdModify')
		if (objModifyButton!=null)
		objModifyButton.disabled = false ;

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
		'<xsl:value-of select="CAN_MODIFY"/>',
		'<xsl:value-of select="CAN_RELEASE"/>',
		'<xsl:value-of select="OTHER_DETAILS" />'
		);
		if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow" ;

		objModifyButton = getElementById('cmdModify')
		if (objModifyButton!=null)
		objModifyButton.disabled = false ;


		this.className="XMLgridRow_selected";
		lastRowSelected = this;
		window.close();
		</xsl:attribute>
		<font size="2">
		<!--<TD>	
				<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">-->
				<TR> 
					<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute>
					<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_1</xsl:attribute> 												
					<TD name="InstId" ><xsl:value-of select="INST_ID" /></TD>
					<TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" />/<xsl:value-of select="SLIP_SR_NO" /></TD>
					<TD name="ClientId" ><xsl:value-of select="CLIENT_ID" /></TD>
					<TD name="TARGET DETAILS" rowspan="2"><xsl:value-of select="OTHER_DETAILS" /></TD>
					<TD name="Isin" ><xsl:value-of select="ISIN" /></TD>
					<TD align="right"><xsl:value-of select="QUANTITY" /></TD>
					<TD rowspan="3" align="center">
						<xsl:if test="(CAN_RELEASE ='Y')">
							<input type="checkBox" >
							<xsl:attribute name="id">chkPendingRelease</xsl:attribute>
							<xsl:attribute name="name">chkPendingRelease</xsl:attribute>
							<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
							</input>
						</xsl:if>
					</TD>
				</TR>
				<TR>
					<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute>
					<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_2</xsl:attribute>
					<TD name="InstNo" ><xsl:value-of select="INSTRUCTION_NO" />.</TD>
					<TD align="right"  name="ExecDate"><xsl:value-of select="EXECUTION_DATE1" /></TD>
					<TD name="ClientId"><xsl:value-of select="FIRST_HOLDER_NAME" /></TD>
					<!--<TD></TD>-->
					<TD  width="10%"><xsl:value-of select="ISIN_NAME" /></TD>
					<TD align="right" name="Valuation">Rs.:<xsl:value-of select="VALUATION" /></TD>
					<TD align="right" name="Slip Value">Rs.:<xsl:value-of select="SLIP_VALUATION" /></TD>
				</TR>
				<TR>
					<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute>
					<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_3</xsl:attribute>
					<TD name="BoStatusDescr" COLSPAN="2"><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>		 
					<!--<TD name="EntryBy" COLSPAN="4">
					<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" width="100%">
					<TR>-->
					<td >Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /></td>
					<td colspan="3">Autho :<xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/></td>
					<!--</TR>
					</TABLE>
					</TD>-->
				</TR>
				<TR >
					<xsl:attribute name="style">BORDER-TOP: black 1px solid</xsl:attribute> 
					<TD colspan="6" style="padding:1px;height:1px;BORDER-TOP: black 1px solid"></TD>
				</TR>	
			<!--</TABLE>
		</TD>
		<TD>
		<xsl:if test="(CAN_RELEASE ='Y')">
		<input type="checkBox" >
		<xsl:attribute name="id">chkPendingRelease</xsl:attribute>
		<xsl:attribute name="name">chkPendingRelease</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
		</input>
		</xsl:if>
		</TD>-->

		</font>
		<!--</TR> -->
	   </SPAN>
	</xsl:for-each>
	<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<!--	</Table>
</div>
</td>        
</tr>  
</TBODY>-->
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

  
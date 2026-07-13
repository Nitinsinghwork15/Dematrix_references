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
function setReturnValue(CLIENT_ID,InstID,InstCode,boStatus,LastModified,CanModify,CanRelease,CanReject)
{   document.all("hdnClientId").value=CLIENT_ID;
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
	if(document.all ("hdn").value == 0)
	{
	}			
	if(CanReject == 'Y')
		document.all("cmdReject").disabled  = false;		
	else
		document.all("cmdReject").disabled  = true ;
	
	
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
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
	<TR>
		
		<TD>Inst ID<br/>Instruction No</TD>
		<TD>Slip No<br/>SrNo.</TD>
		<TD>CLIENT ID</TD>
		<TD id="TdTargetClient">Target Details</TD>
		<TD id="tdSettlement">Settlement</TD>
		<TD>ISIN</TD>
		<TD>QUANTITY</TD>
		<TD>Exec Date</TD>
		<TD id="TdValuation">Valuation</TD>
		<TD>Slip Value</TD>
		<TD>STATUS</TD>
		<TD colspan="2">Audit Trail Details</TD>
		<Td>Reject<br/>
			<input type="checkBox">
				<xsl:attribute name="id">chkStatusALL</xsl:attribute>
				<xsl:attribute name="name">chkStatusALL</xsl:attribute>
				<xsl:attribute name="value">ALL</xsl:attribute>
				<xsl:attribute name="onclick">SelectAllRejectCheckBoxes(this.checked)</xsl:attribute>
			</input>
		</Td>
	</TR>
</THEAD>

<TBODY>              
<xsl:for-each select="NewDataSet/INSTRUCTIONS">

 <script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY"/>',
'<xsl:value-of select="CAN_RELEASE"/>',
'<xsl:value-of select="CAN_REJECT"/>'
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
setReturnValue('<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY"/>',
'<xsl:value-of select="CAN_RELEASE"/>',
'<xsl:value-of select="CAN_REJECT"/>'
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

		   <TD name="InstId" ><xsl:value-of select="INST_ID" /><br/><xsl:value-of select="INSTRUCTION_NO" /></TD>
		   <TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" />/<xsl:value-of select="SLIP_SR_NO" /></TD>
		   <TD name="ClientId" >
				<xsl:value-of select="CLIENT_ID" /><br/>
				<xsl:value-of select="FIRST_HOLDER_NAME" />
		   </TD>
		   
		   <TD name="TARGET DETAILS"><xsl:value-of select="OTHER_DETAILS" /></TD>
		   <TD></TD>
		   <TD name="Isin" >
					<xsl:value-of select="ISIN" /><br/>
					<xsl:value-of select="ISIN_NAME" />
		   </TD>
		   
		   <TD align="right"><xsl:value-of select="QUANTITY" /></TD>
		
		
		
			<TD align="right"  name="ExecDate"><xsl:value-of select="EXECUTION_DATE1" /></TD>
			<TD align="right" name="Valuation">Rs.:<xsl:value-of select="VALUATION" /></TD>
			<TD align="right" name="Slip Value">Rs.:<xsl:value-of select="SLIP_VALUATION" /></TD>
		
		<TD name="BoStatusDescr" COLSPAN="2"><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>		 
		<TD name="EntryBy">
			<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" width="100%">
				
					<tr>Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /></tr>
					<tr >Autho :<xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/></tr>
					<tr>Autho 2 :<xsl:value-of select="AUTHORISED_BY2"/> <xsl:value-of select="AUTHORISED_ON2"/></tr>
				
			</TABLE>
		</TD>

<TD align="center" width="55" >
	<xsl:if test="(CAN_REJECT ='Y')" >
	<input type="checkBox" >
	<xsl:attribute name="id">chkRejectInst</xsl:attribute>
	<xsl:attribute name="name">chkRejectInst</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
	</input>
	</xsl:if>
</TD>
</font>
</TR>
</xsl:for-each>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>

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
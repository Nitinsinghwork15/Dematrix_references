<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:key name="SLIP_NO_Key" match="INSTRUCTIONS" use="concat(SLIP_NO, SLIP_SERIES,  CLIENT_ID, TARGET_CLIENT, SETTLEMENT_DETAILS, EXECUTION_DATE1)"/>
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 

function cmbAction_click(mAction,mInstId,bAction)
{
	document.all("chkReleaseInst"+mInstId).checked = false;
	document.all("chkRejectInst"+mInstId).checked = false;
	document.all("chkCancelInst"+mInstId).checked = false;
	
	if(mAction == "Release")
		document.all("chkReleaseInst"+mInstId).checked = bAction;
	if(mAction == "Cancel")
		document.all("chkCancelInst"+mInstId).checked = bAction;
	if(mAction == "Reject")
		document.all("chkRejectInst"+mInstId).checked = bAction;
}

function window_cancel() { 
	lastRowSelected = null;   
    window.returnValue =  null;	
    return false;    
} 
function setReturnValue(CLIENT_ID,InstID,InstCode,boStatus,LastModified,CanModify,CanRelease,CanReject, ClientId)
{   document.all("hdnClientId").value=CLIENT_ID;
	retVal.InstID = InstID;		  
	retVal.LastModified = LastModified;		
	retVal.InstructionType = InstCode
	document.all("hdnClientId").value   = ClientId ;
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
</HEAD>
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
<TABLE BORDER="1" WIDTH="100%" bordercolor="black" frame="box" cellspacing="0"> 


<xsl:for-each select="INSTRUCTIONS[count(. | key('SLIP_NO_Key', concat(SLIP_NO, SLIP_SERIES,  CLIENT_ID, TARGET_CLIENT, SETTLEMENT_DETAILS, EXECUTION_DATE1))[1])=1]">
<THEAD ALIGN="CENTER" >
<tr style="display:none">
<td width="30px">1</td>
<td width="1px">2</td>
<td width="30px">3</td>
<td width="25px">4</td>
<td width="250px">5</td>
<td width="75px">6</td>
<td width="50px">7</td>
<td width="75px">8</td>
<td width="70px">9</td>
<td width="2px">10</td>
<td width="2%">11</td>
</tr>
<TR >
	<TD  BGCOLOR="SILVER" >Slip No</TD>
	<TD colspan="2"><xsl:value-of select="SLIP_SERIES" /> <xsl:value-of select="SLIP_NO" /></TD>
	<TD BGCOLOR="SILVER">CLIENT ID</TD>
	 <TD name="ClientId"   colspan = "4">
				<u><xsl:value-of select="CLIENT_ID" /></u>&#160;
				<xsl:value-of select="FIRST_HOLDER_NAME" />
			</TD>
	<TD  BGCOLOR="SILVER">Exec Date</TD>
	<TD name="ExecDate"  colspan = "2"><xsl:value-of select="EXECUTION_DATE1" /></TD>
</TR>

<tr>
	<TD id="TdTargetClient"  BGCOLOR="SILVER">Target Details</TD>
	<TD name="TARGET DETAILS" colspan = "10" align="left"><xsl:value-of select="OTHER_DETAILS" /></TD>
	<!--<TD id="tdSettlement"  BGCOLOR="SILVER" >Settlement</TD>
	 <TD name="SETTLEMENT_DETAILS" colspan = "1"> &#160; </TD> -->
</tr>

<tr BGCOLOR="SILVER">
<td>Inst Id. <br/> Inst No.</td>
<td >Sr. No</td>
<TD>ISIN</TD>
<TD colspan="2">COMPANY NAME</TD>
<TD>Quantity</TD>
<TD>
	Action<br></br>
	<select>
		<xsl:attribute name="id">cmbActionAll</xsl:attribute>
		<xsl:attribute name="name">cmbActionAll</xsl:attribute>
		<xsl:attribute name="onchange">SelectAll(this.value)</xsl:attribute>
		<option><xsl:attribute name="value">[Select]</xsl:attribute>[Select All]</option>
		<option><xsl:attribute name="value">Release</xsl:attribute>Release All</option>
		<option><xsl:attribute name="value">Reject</xsl:attribute>Reject All</option>
		<option><xsl:attribute name="value">Cancel</xsl:attribute>Cancel All</option>
	</select>
</TD>
<TD id="TdValuation">Valuation (Rs.)</TD>
<td colspan="2">Status</td>
<td>Audit Trail</td>
</tr>
</THEAD>
<TBODY>
<xsl:for-each select="key('SLIP_NO_Key', concat(SLIP_NO, SLIP_SERIES,  CLIENT_ID, TARGET_CLIENT, SETTLEMENT_DETAILS, EXECUTION_DATE1))">
            <xsl:sort select="ISIN"/>

 <script> RecordCount = RecordCount + 1; </script>
<TR>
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
'<xsl:value-of select="CAN_REJECT"/>',
'<xsl:value-of select="CLIENT_ID" />'
);
//if(lastRowSelected != null)
//lastRowSelected.bgColor="";

objModifyButton = getElementById('cmdModify')
if (objModifyButton!=null)
objModifyButton.disabled = false ;

this.className="XMLgridRow";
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
'<xsl:value-of select="CAN_REJECT"/>',
'<xsl:value-of select="CLIENT_ID" />'
);
//if(lastRowSelected != null)
//lastRowSelected.bgColor="";

objModifyButton = getElementById('cmdModify')
if (objModifyButton!=null)
objModifyButton.disabled = false ;

this.className="XMLgridRow";
lastRowSelected = this;

</xsl:attribute>
<font size="2">
		   <TD name="InstId"><xsl:value-of select="INST_ID" /><br/><xsl:value-of select="INSTRUCTION_NO" /></TD>
		   <td align="right"><xsl:value-of select="SLIP_SR_NO" /> </td>
		   <TD name="Isin"><b><xsl:value-of select="ISIN" /></b></TD>
		   <TD colspan="2"><xsl:value-of select="ISIN_NAME" /></TD>
		   <TD align="right"><xsl:value-of select="QUANTITY" /></TD>
		   <TD ALIGN="CENTER">
				<select>
					<xsl:attribute name="id">cmbAction<xsl:value-of select="INST_ID" /></xsl:attribute>
					<xsl:attribute name="onchange">cmbAction_click(this.value,'<xsl:value-of select="INST_ID" />',true)</xsl:attribute>
					<xsl:attribute name="name">cmbAction</xsl:attribute>
					<xsl:attribute name="title"><xsl:value-of select="INST_ID" /></xsl:attribute>
					
					<option><xsl:attribute name="value">Select</xsl:attribute>[Select]</option>
					
					<xsl:if test="(CAN_RELEASE ='Y')">
					<option><xsl:attribute name="value">Release</xsl:attribute>Release</option>
					</xsl:if>
					
					<xsl:if test="(CAN_REJECT ='Y')" >
					<option><xsl:attribute name="value">Reject</xsl:attribute>Reject</option>
					</xsl:if>
					
					<xsl:if test="(CAN_CANCEL ='Y' or BO_STATUS = '1002')" >
					<option><xsl:attribute name="value">Cancel</xsl:attribute>Cancel</option>
					</xsl:if>
				</select>
		   </TD>
		   <TD align="right" name="Valuation"><xsl:value-of select="VALUATION" /></TD>
		   <TD name="BoStatusDescr" colspan="2"><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>
		   <TD name="EntryBy" align="center">
				<span>
				<xsl:attribute name="title">Entry: <xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /> Autho: <xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/> Autho 2: <xsl:value-of select="AUTHORISED_BY2"/> <xsl:value-of select="AUTHORISED_ON2"/></xsl:attribute>
				...</span>

				<input type="checkBox" style="display:none">
					<xsl:attribute name="id">chkReleaseInst<xsl:value-of select="INST_ID" /></xsl:attribute>
					<xsl:attribute name="name">chkReleaseInst</xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
				</input>

				<input type="checkBox" style="display:none">
					<xsl:attribute name="id">chkRejectInst<xsl:value-of select="INST_ID" /></xsl:attribute>
					<xsl:attribute name="name">chkRejectInst</xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
				</input>
				
				<input type="checkBox" style="display:none">
					<xsl:attribute name="id">chkCancelInst<xsl:value-of select="INST_ID" /></xsl:attribute>
					<xsl:attribute name="name">chkCancelInst</xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
				</input>
			</TD>
		   
		   
		   <!--
		   <TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" /><br/><xsl:value-of select="SLIP_SR_NO" /></TD>
		   <TD name="ClientId" >
				<xsl:value-of select="CLIENT_ID" /><BR/>
				<xsl:value-of select="FIRST_HOLDER_NAME" />
		   </TD>
		   
		   
		   
		   
			<TD align="right"  name="ExecDate"><xsl:value-of select="EXECUTION_DATE1" /></TD>
			-->


					 
			
			
			


</font>
</TR>
</xsl:for-each>

</TBODY>
</xsl:for-each>
</TABLE>


</font>

</xsl:template>
</xsl:stylesheet>  
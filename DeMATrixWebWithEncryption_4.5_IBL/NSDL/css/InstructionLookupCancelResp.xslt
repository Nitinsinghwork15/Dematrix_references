<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var iCanCount=0;
var iCanReenterCount=0;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 

function chkCancelInst_Onclick(iStatus,bchkFlag)
{

	
	if(iStatus == '1011' || iStatus == '1002')
	{
		if(bchkFlag == true)
			iCanReenterCount = iCanReenterCount + 1;	
		else
			iCanReenterCount = iCanReenterCount - 1;	
	}
	else
	{
		if(bchkFlag == true)
			iCanCount = iCanCount + 1;	
		else
			iCanCount = iCanCount - 1;	
	}
	
}

function window_cancel() { 
	lastRowSelected = null; 
    window.returnValue =  null;	
    return false;     
} 
function setReturnValue(InstID,InstCode,boStatus,LastModified,CanModify,CanCancel)
{ 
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
	if(CanCancel == 'N')
		document.all("cmdCancelInst").disabled  = true ;
	else
		document.all("cmdCancelInst").disabled  = false;
	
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
		<TH>
			<TABLE BORDER="1" WIDTH="100%">
				<TR ALIGN="CENTER" BGCOLOR="SILVER"><TH width="10%">ID</TH><TH  width="10%">INSTR. NO</TH><TH width="10%">SLIP NO</TH><TH  width="5%">SLIP SR. NO.</TH><TH  width="10%">CLIENT ID</TH><TH width="10%">ISIN</TH><TH width="10%">QUANTITY</TH><TH width="10%">VALUATION</TH><TH width="10%">EXEC DATE</TH></TR>
				<TR ALIGN="Left" BGCOLOR="SILVER"><TH colspan="9">TARGET DETAILS</TH></TR>
				<TR ALIGN="CENTER" BGCOLOR="SILVER"><TH colspan="3"  width="10%">BO STATUS</TH><TH>ENTRY BY</TH><TH>ENTRY ON</TH><TH>AUTHO BY</TH><TH>AUTHO ON</TH><TH>AUTHO BY2</TH><TH>AUTHO ON2</TH></TR>
			</TABLE>
		</TH>
		<TH>CAN<br/>CEL<br/>
			<input type="checkBox" >
			<xsl:attribute name="id">chkStatusALL</xsl:attribute>
			<xsl:attribute name="name">chkStatusALL</xsl:attribute>
			<xsl:attribute name="value">ALL</xsl:attribute>
			<xsl:attribute name="onclick">SelectAllCancelCheckBoxes(this.checked)</xsl:attribute>
			</input>
		</TH>
	</TR>
</THEAD>
<TBODY>
<tr>
<td colspan="10">
<div id="div1" style="OVERFLOW: auto; HEIGHT: 210px">
<Table>                    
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
setReturnValue(
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY"/>',
'<xsl:value-of select="CAN_CANCEL"/>'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
objModifyButton = getElementById('cmdModify')
if (objModifyButton!=null)
objModifyButton.disabled = false ;

this.className="XMLgridRow_selected";
lastRowSelected = this; 
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue(
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY"/>',
'<xsl:value-of select="CAN_CANCEL"/>'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";

objModifyButton = getElementById('cmdModify')
if (objModifyButton!=null)
objModifyButton.disabled = false ;


this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>
<font size="2">
<TD>
	<TABLE BORDER="1" WIDTH="100%">
		<TR> 
			<TD name="InstId" width="10%"><xsl:value-of select="INST_ID" /></TD>
			<TD name="InstNo" width="10%"><xsl:value-of select="INSTRUCTION_NO" /></TD>
			<TD name="SlipSeries" width="10%" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" /></TD>
			<TD name="SlipSrNo" width="5%"><xsl:value-of select="SLIP_SR_NO" /></TD>
			<TD name="ClientId" width="10%"><xsl:value-of select="CLIENT_ID" /></TD>
			<TD name="Isin" width="10%"><xsl:value-of select="ISIN" /></TD>
			<TD align="right" width="10%"><xsl:value-of select="QUANTITY" /></TD>
			<TD align="right"  width="10%" name="Valuation"><xsl:value-of select="VALUATION" /></TD>
			<TD align="right"  width="10%" name="ExecDate"><xsl:value-of select="EXECUTION_DATE1" /></TD>
		</TR>
		<TR>
			<TD name="OthrDtls" colspan="9"><xsl:value-of select="OTHER_DETAILS" /></TD>
		</TR>
		<TR>
			<TD name="BoStatusDescr"  width="25%" colspan="3"><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>
			<TD name="EntryBy"><xsl:value-of select="ENTRY_BY" /> </TD>
			<TD name="EntryOn"><xsl:value-of select="ENTRY_ON" /></TD>
			<TD name="AuthoBy"><xsl:value-of select="AUTHORISED_BY"/></TD>
			<TD name="AuthoOn"><xsl:value-of select="AUTHORISED_ON"/></TD>
			<TD name="AuthoBy2"><xsl:value-of select="AUTHORISED_BY2"/></TD>
			<TD name="AuthoOn2"><xsl:value-of select="AUTHORISED_ON2"/></TD>
		</TR>
		<TR>
			<TD name="OthrDtls" colspan="9"><xsl:value-of select="RESPONSE" /></TD>
		</TR>
	</TABLE>
</TD>
<TD>
<xsl:if test="(CAN_CANCEL ='Y' or BO_STATUS = '1002')">
<input type="checkBox" >
<xsl:attribute name="id">chkCancelInst</xsl:attribute>
<xsl:attribute name="name">chkCancelInst</xsl:attribute>
<xsl:attribute name="value"> <xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
<xsl:attribute name="onclick">chkCancelInst_Onclick('<xsl:value-of select="BO_STATUS" />',this.checked);</xsl:attribute>
<xsl:attribute name="title">'<xsl:value-of select="BO_STATUS" />'</xsl:attribute>
</input>
</xsl:if>
</TD>
</font>
</TR>
</xsl:for-each>
</Table>
</div>
</td>
</tr>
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
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
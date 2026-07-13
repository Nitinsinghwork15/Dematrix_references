<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var InstCode = "";
var lastInstIdSelected = null;

function window_cancel() {
	lastRowSelected = null; 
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
//	if (boStatus =='1001' || boStatus == '1006' || boStatus == '1011' )	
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
	try{
	if(CanRelease == 'N')
		document.all("cmdRelease").disabled  = true ;		
	else
		document.all("cmdRelease").disabled  = false ;		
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
function chkStatus_onClick(BoStatus,mCtrl)
{
//	alert(BoStatus);
	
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
<!--<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH><TABLE BORDER="1" WIDTH="100%">-->
	<TR ALIGN="CENTER" BGCOLOR="SILVER">
		<TD width="10%">ID</TD><TD  width="10%">INSTR. NO</TD><TD width="10%">SLIP NO</TD><TD  width="5%">SLIP SR. NO.</TD><TD  width="10%">CLIENT ID</TD><TD width="10%">ISIN</TD><TD width="10%">QUANTITY</TD><TD width="10%">VALUATION</TD><TD width="10%">EXEC DATE</TD>
		<TD ALIGN="CENTER" ROWSPAN="3" COLSPAN="0">RELEASE
		<input type="checkBox" >
			<xsl:attribute name="id">chkStatusALL</xsl:attribute>
			<xsl:attribute name="name">chkStatusALL</xsl:attribute>
			<xsl:attribute name="value">ALL</xsl:attribute>
			<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
			</input>
		</TD>
	</TR>
	<TR ALIGN="Left" BGCOLOR="SILVER"><TD colspan="9">TARGET DETAILS</TD></TR>
	<TR ALIGN="CENTER" BGCOLOR="SILVER"><TD colspan="3"  width="10%">BO STATUS</TD><TD>ENTRY BY</TD><TD>ENTRY ON</TD><TD>AUTHO BY</TD><TD>AUTHO ON</TD><TD>AUTHO BY2</TD><TD>AUTHO ON2</TD></TR>
	<!--</TABLE>
</TH>
<TH>RELEASE
<input type="checkBox" >
	<xsl:attribute name="id">chkStatusALL</xsl:attribute>
	<xsl:attribute name="name">chkStatusALL</xsl:attribute>
	<xsl:attribute name="value">ALL</xsl:attribute>
	<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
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
<!--<TR class="XMLgridRow" valign="top">	 -->
<xsl:attribute name="onmouseover">//this.bgColor="red";</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";</xsl:attribute>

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
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY" />',
'<xsl:value-of select="CAN_RELEASE" />',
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
'<xsl:value-of select="CAN_MODIFY" />',
'<xsl:value-of select="CAN_RELEASE" />',
'<xsl:value-of select="OTHER_DETAILS" />'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window.close();
</xsl:attribute>
<font size="2">
<!--
<TD>	
		<TABLE BORDER="1" WIDTH="100%">-->
		<TR> 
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
			<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute>
			<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_1</xsl:attribute> 
			<TD name="InstId" width="10%"><xsl:value-of select="INST_ID" /></TD>
			<TD name="InstNo" width="10%"><xsl:value-of select="INSTRUCTION_NO" /></TD>
			<TD name="SlipSeries" width="10%" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" /></TD>
			<TD name="SlipSrNo" width="5%"><xsl:value-of select="SLIP_SR_NO" /></TD>
			<TD name="ClientId" width="10%"><xsl:value-of select="CLIENT_ID" /></TD>
			<TD name="Isin" width="10%"><xsl:value-of select="ISIN" /></TD>
			<TD align="right" width="10%"><xsl:value-of select="QUANTITY" /></TD>
			<TD align="right"  width="10%" name="Valuation"><xsl:value-of select="VALUATION" /></TD>
			<TD align="right"  width="10%" name="ExecDate"><xsl:value-of select="EXECUTION_DATE1" /></TD>
			<TD  rowspan="3" align="center">
				<xsl:if test="(CAN_RELEASE ='Y')" >
					<input type="checkBox" >
						<xsl:attribute name="id">chkStatus</xsl:attribute>
						<xsl:attribute name="name">chkStatus</xsl:attribute>
						<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
						<xsl:attribute name="onclick">
								chkStatus_onClick('<xsl:value-of select="BO_STATUS" />',this);
						</xsl:attribute>
					</input>		
				</xsl:if>
			</TD>
		</TR>
		<TR>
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
			<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute>
			<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_2</xsl:attribute> 
			<TD name="OthrDtls" colspan="9"><xsl:value-of select="OTHER_DETAILS" /></TD>
		</TR>
		<TR>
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
			<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute>
			<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_3</xsl:attribute> 
			<TD name="BoStatusDescr"  width="25%" colspan="3"><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>
			<TD name="EntryBy"><xsl:value-of select="ENTRY_BY" /> </TD>
			<TD name="EntryOn"><xsl:value-of select="ENTRY_ON" /></TD>
			<TD name="AuthoBy"><xsl:value-of select="AUTHORISED_BY"/></TD>
			<TD name="AuthoOn"><xsl:value-of select="AUTHORISED_ON"/></TD>
			<TD name="AuthoBy2"><xsl:value-of select="AUTHORISED_BY2"/></TD>
			<TD name="AuthoOn2"><xsl:value-of select="AUTHORISED_ON2"/></TD>
		</TR>
		<TR>
			<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute>
			<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_4</xsl:attribute> 
			<TD colspan="9"><xsl:value-of select="RESPONSE" /></TD>
		</TR>
		<TR >
			<xsl:attribute name="style">BORDER-TOP: black 1px solid</xsl:attribute> 
			<TD colspan="9" style="padding:1px;height:1px;BORDER-TOP: black 1px solid"></TD>
		</TR>
<!--
	</TABLE>
</TD>

<TD>
<xsl:if test="(CAN_RELEASE ='Y')" >
	<input type="checkBox" >
	<xsl:attribute name="id">chkStatus</xsl:attribute>
	<xsl:attribute name="name">chkStatus</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
	<xsl:attribute name="onclick">
			chkStatus_onClick('<xsl:value-of select="BO_STATUS" />',this);
	</xsl:attribute>
	</input>		
</xsl:if>
</TD>
-->
</font>
<!--</TR>-->
</SPAN>
</xsl:for-each>
<!--</Table>-->
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<!--</div>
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

  
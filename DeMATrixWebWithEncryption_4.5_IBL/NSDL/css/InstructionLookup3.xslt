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

function window_cancel() {
	lastRowSelected = null; 
    window.returnValue =  null;	 
    return false;    
} 
function setReturnValue(CLIENT_ID,InstID,InstCode,boStatus,LastModified,CanModify,CanRelease,HAS_WARNINGS, ClientId,SLIP_SERIES,SLIP_No)
{ 	document.all("hdnClientId").value=CLIENT_ID;
	retVal.InstID = InstID;	
	retVal.LastModified = LastModified;		
	retVal.InstructionType = InstCode	
	//alert(InstCode);
	document.all("hdnClientId").value  = ClientId ;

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
<font size="2">

<TABLE BORDER="1" WIDTH="100%" bordercolor="black" frame="box" cellspacing="0"> 


<xsl:for-each select="INSTRUCTIONS[count(. | key('SLIP_NO_Key', concat(SLIP_NO, SLIP_SERIES,  CLIENT_ID, TARGET_CLIENT, SETTLEMENT_DETAILS, EXECUTION_DATE1))[1])=1]">
<THEAD ALIGN="CENTER" >
<TR >
	
	<TD  BGCOLOR="SILVER" width="10%">Slip No</TD>
	<TD ><xsl:value-of select="SLIP_SERIES" /> <br/> <xsl:value-of select="SLIP_NO" /></TD>
	<TD BGCOLOR="SILVER">CLIENT ID</TD>
	 <TD name="ClientId"   colspan = "4">
				<u><xsl:value-of select="CLIENT_ID" /></u>&#160;
				<xsl:value-of select="FIRST_HOLDER_NAME" />
			</TD>
	<TD  BGCOLOR="SILVER">Exec Date</TD>
	<TD name="ExecDate"  colspan = "1"><xsl:value-of select="EXECUTION_DATE1" /></TD>
</TR>

<tr>
	<TD id="TdTargetClient"  BGCOLOR="SILVER">Target client</TD>
	<TD name="TARGET_CLIENT"  colspan = "6">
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
	
	<TD name="SETTLEMENT_DETAILS"  colspan = "1">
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
<TD>Release
<!--
		<input type="checkBox" >
		<xsl:attribute name="id">chkStatusALL</xsl:attribute>
		<xsl:attribute name="name">chkStatusALL</xsl:attribute>
		<xsl:attribute name="value">ALL</xsl:attribute>
		<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
		</input>
		-->
	</TD>
<TD id="TdValuation">Valuation</TD>
<td>Status</td>
<td>Audit Trail Details</td>
</tr>
</THEAD>
 <xsl:for-each select="key('SLIP_NO_Key', concat(SLIP_NO, SLIP_SERIES,  CLIENT_ID, TARGET_CLIENT, SETTLEMENT_DETAILS, EXECUTION_DATE1))">
            <xsl:sort select="ISIN"/>

<TBODY>                    

 <script> RecordCount = RecordCount + 1; </script>
<TR valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute> 
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>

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

<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="INST_ID" />',
'<xsl:value-of select="INST_CODE" />',
'<xsl:value-of select="BO_STATUS" />',
'<xsl:value-of select="LAST_MODIFIED_ON" />',
'<xsl:value-of select="CAN_MODIFY" />',
'<xsl:value-of select="CAN_RELEASE" />',
'<xsl:value-of select="HAS_WARNINGS" />',
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="SLIP_SERIES"/>',
'<xsl:value-of select="SLIP_NO" />'
);
if(lastRowSelected != null)
lastRowSelected.bgColor="";
//this.bgColor="#ebf2ff";
this.className="XMLgridRow";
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
'<xsl:value-of select="CLIENT_ID" />',
'<xsl:value-of select="SLIP_SERIES"/>',
'<xsl:value-of select="SLIP_NO" />'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
this.bgColor="#ebf2ff";
lastRowSelected = this;
window.close();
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
		
		
			<TD name="InstId" ><xsl:value-of select="INST_ID" /><br/><xsl:value-of select="INSTRUCTION_NO" /></TD>
				<td><xsl:value-of select="SLIP_SR_NO" /> </td>
			<TD name="Isin" >
				<u><xsl:value-of select="ISIN" /></u> 
			</TD>
			<TD>
				<xsl:value-of select="ISIN_NAME" />
			</TD>
		   <TD  ><xsl:value-of select="QUANTITY" /></TD>
		   
		  
			
	<TD align="center" >               
		<xsl:if test="(CAN_RELEASE ='Y')" > 
		<input type="checkBox">
		<xsl:attribute name="id">chkStatus</xsl:attribute>
		<xsl:attribute name="name">chkStatus</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
		<xsl:attribute name="onclick">
				chkStatus_onClick('<xsl:value-of select="BO_STATUS" />',this);
		</xsl:attribute>

		</input>
		</xsl:if>
	</TD>
		 
			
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
<TD name="BoStatusDescr" ><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>		 
			<TD name="EntryBy" >
						Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" />
						<br/>Autho :<xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/>
			</TD>
			
			
			
</TR>
</TBODY>
</xsl:for-each>

<TR><TD  colspan="9" height="10px"></TD></TR>
</xsl:for-each>
</TABLE>

</font>

</xsl:template>
</xsl:stylesheet>

  

  <!--
  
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
function setReturnValue(InstID,InstCode,boStatus,LastModified,CanModify,CanRelease,HAS_WARNINGS)
{ 	
	retVal.InstID = InstID;	
	retVal.LastModified = LastModified;		
	retVal.InstructionType = InstCode	
	//alert(InstCode);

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
<TABLE BORDER="1" WIDTH="100%" bordercolor="black" > 
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
	<TD>Inst. Id<br/>Inst. No</TD>
	<TD>Slip No<br/>Sr No</TD>
	<TD>Client Id</TD>
	<TD id="TdTargetClient">Target client</TD>
	<TD id="tdSettlement">Settlement</TD>
	<TD>ISIN</TD>
	<TD>Quantity</TD>
	<TD>Exec Date</TD>
	<TD>Release<br/>
		<input type="checkBox" >
		<xsl:attribute name="id">chkStatusALL</xsl:attribute>
		<xsl:attribute name="name">chkStatusALL</xsl:attribute>
		<xsl:attribute name="value">ALL</xsl:attribute>
		<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
		</input>
	</TD>
	<TD>Status</TD>
	<TD id="TdValuation">Valuation</TD>
	<TD>Audit Trail Details</TD>

</TR>
</THEAD>
<TBODY>                    
<xsl:for-each select="NewDataSet/INSTRUCTIONS">
 <script> RecordCount = RecordCount + 1; </script>
<TR valign="top">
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
'<xsl:value-of select="HAS_WARNINGS" />'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
this.bgColor="#ebf2ff";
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
'<xsl:value-of select="HAS_WARNINGS" />'
);
if(lastRowSelected != null)
lastRowSelected.className="XMLgridRow";
this.bgColor="#ebf2ff";
lastRowSelected = this;
window.close();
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
				
		   <TD name="InstId" ><xsl:value-of select="INST_ID" /><br/><xsl:value-of select="INSTRUCTION_NO" /></TD>
		   <TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" /><br/><xsl:value-of select="SLIP_SR_NO" /></TD>
		   <TD name="ClientId" >
				<u><xsl:value-of select="CLIENT_ID" /></u><BR/>
				<xsl:value-of select="FIRST_HOLDER_NAME" />
			</TD>
		   <TD name="TARGET_CLIENT" >
				<xsl:choose>
					<xsl:when test="INST_CODE[. = 'A' or . = 'B' or . = 'W' or . = 'C']">
					<script>document.all("TdTargetClient").innerText='';</script>
					</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="TARGET_CLIENT" />
				</xsl:otherwise>
				</xsl:choose>
		   </TD>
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
		   <TD name="Isin" >
				<u><xsl:value-of select="ISIN" /></u> <BR/>
				<xsl:value-of select="ISIN_NAME" />
			</TD>
		   <TD  ><xsl:value-of select="QUANTITY" /></TD>
			<TD name="ExecDate" ><xsl:value-of select="EXECUTION_DATE1" /></TD>
	<TD align="center" >               
		<xsl:if test="(CAN_RELEASE ='Y')" > 
		<input type="checkBox">
		<xsl:attribute name="id">chkStatus</xsl:attribute>
		<xsl:attribute name="name">chkStatus</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
		<xsl:attribute name="onclick">
				chkStatus_onClick('<xsl:value-of select="BO_STATUS" />',this);
		</xsl:attribute>

		</input>
		</xsl:if>
	</TD>
		 
			<TD name="BoStatusDescr" ><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>		 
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

			<TD name="EntryBy" >
						Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" />
						<br/>Autho :<xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/>
			</TD>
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

  
  -->
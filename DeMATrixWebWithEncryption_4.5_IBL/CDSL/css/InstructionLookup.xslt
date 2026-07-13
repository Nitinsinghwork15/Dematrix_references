<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<HEAD>
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var lastInstIdSelected = null;
var InstCode = "";
function window_cancel() {
	lastRowSelected = null; 
    window.returnValue =  null;	 
    return false;    
} 
function setReturnValue(CLIENT_ID,InstID,InstCode,boStatus,LastModified,CanModify,CanRelease,HAS_WARNINGS)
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
	document.all("hdnHasWarnings").value   = HAS_WARNINGS ;	
	document.all("hdnInstId").value=InstID;
	//alert(InstCode);
	//if (boStatus =='1001' || boStatus == '1006' || boStatus == '1011'|| (boStatus == '51' &amp;&amp; InstCode == 'A'))
	try
	{
	if (CanModify=='Y')
	document.all("cmdModify").disabled  = false ;	
	else 			
	document.all("cmdModify").disabled  = true ;	
	}catch(e){}
	try
	{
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
			//alert("Selected instruction will be pending for double authorisation.");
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
	<!--	<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
			<TR>
				<TD>-->
					<!--<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%"> -->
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
									<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
								</input>
							</TD>							
						</TR>
						<TR ALIGN="Left" BGCOLOR="SILVER">
							<TD >Instruction No</TD>
							<TD>Exec Date</TD>
							<TD>Client Name</TD>
							<TD>Company Name</TD> 
							<TD>Valuation</TD>								
							<TD>Slip Value</TD>
						</TR>
						<TR ALIGN="left" BGCOLOR="SILVER">
							<TD colspan="1">BO STATUS</TD>
							<TD colspan="5" > Audit Trail Details</TD>								
						</TR>					
					<!--</TABLE>				
				</TD>
				<TH>RELEASE
				<input type="checkBox" >
					<xsl:attribute name="id">chkStatusALL</xsl:attribute>
					<xsl:attribute name="name">chkStatusALL</xsl:attribute>
					<xsl:attribute name="value">ALL</xsl:attribute>
					<xsl:attribute name="onclick">SelectAllReleaseCheckBoxes(this.checked)</xsl:attribute>
					</input>
				</TH>
			</TR>
		</THEAD> -->
		<!--<TBODY>                    
			<tr>
				<td colspan="10">
					<div id="div1" style="OVERFLOW: auto; HEIGHT: 210px">-->
						<!--<SPAN style="CURSOR: hand; BACKGROUND-COLOR: #aabbcc" valign="top" >-->
							<xsl:for-each select="NewDataSet/INSTRUCTIONS">
								<script> RecordCount = RecordCount + 1; </script>
									<SPAN style="CURSOR: hand; BACKGROUND-COLOR: #aabbcc" valign="top" >
									<!--<TR class="XMLgridRow" valign="top">-->
										<xsl:attribute name="onmouseover"></xsl:attribute> 
										<xsl:attribute name="onmouseout"></xsl:attribute>										
										<xsl:attribute name="id"><xsl:value-of select="INST_ID" /></xsl:attribute> 
										<xsl:attribute name="onclick">
											setReturnValue(
											'<xsl:value-of select="CLIENT_ID" />',
											'<xsl:value-of select="INST_ID" />',
											'<xsl:value-of select="INST_CODE" />',
											'<xsl:value-of select="BO_STATUS" />',
											'<xsl:value-of select="LAST_MODIFIED_ON" />',
											'<xsl:value-of select="CAN_MODIFY" />',
											'<xsl:value-of select="CAN_RELEASE" />',
											'<xsl:value-of select="HAS_WARNINGS" />',
											'<xsl:value-of select="OTHER_DETAILS" />'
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
											'<xsl:value-of select="CAN_RELEASE" />',
											'<xsl:value-of select="HAS_WARNINGS" />',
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
										<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
										<SPAN>
											<xsl:attribute name="style">
											<xsl:if test="BO_STATUS = 1001 or BO_STATUS = 1006" >
												<xsl:if test="SECOND_AUTH_REQUIRED = 'Y'" >				
													cursor:hand; color:red
												</xsl:if>
												<xsl:if test="SECOND_AUTH_REQUIRED != 'Y'" >				
													cursor:hand;
												</xsl:if>
											</xsl:if>	
											</xsl:attribute>-->
										
											<TR> 
												<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute>
												<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_1</xsl:attribute> 												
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
												<TD name="InstId" ><xsl:value-of select="INST_ID" /></TD>
												<TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" />/<xsl:value-of select="SLIP_SR_NO" /></TD>
												<TD name="ClientId" ><xsl:value-of select="CLIENT_ID" /></TD>
												<TD name="TARGET DETAILS" rowspan="2"><xsl:value-of select="OTHER_DETAILS" /></TD>
												<TD name="Isin" ><xsl:value-of select="ISIN" /></TD>
												<TD align="right"><xsl:value-of select="QUANTITY" /></TD>
												<td align="center" rowspan="3">
													<xsl:if test="(CAN_RELEASE ='Y')">
													<input type="checkBox" >
													<xsl:attribute name="id">chkStatus</xsl:attribute>
													<xsl:attribute name="name">chkStatus</xsl:attribute>
													<xsl:attribute name="value"><xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
													<xsl:attribute name="onclick">
															chkStatus_onClick('<xsl:value-of select="BO_STATUS" />',this);
													</xsl:attribute>
													</input>
													</xsl:if>
												</td>
											   
											</TR>
											<TR>
												<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute> 
												<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_2</xsl:attribute>												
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
												<TD name="InstNo" ><xsl:value-of select="INSTRUCTION_NO" />.</TD>
												<TD align="right"  name="ExecDate"><xsl:value-of select="EXECUTION_DATE1" /></TD>
												<TD name="ClientId"><xsl:value-of select="FIRST_HOLDER_NAME" /></TD>											
												<TD  width="10%"><xsl:value-of select="ISIN_NAME" /></TD>
												<TD align="right" name="Valuation">Rs.:<xsl:value-of select="VALUATION" /></TD>
												<TD align="right" name="Slip Value">Rs.:<xsl:value-of select="SLIP_VALUATION" /></TD>
												
											</TR>
											<TR>							
												<xsl:attribute name="bgcolor">#aabbcc</xsl:attribute> 
												<xsl:attribute name="id"><xsl:value-of select="INST_ID" />_3</xsl:attribute>												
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
												<TD name="BoStatusDescr"><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>		 
												<!--<TD name="EntryBy"   COLSPAN="5">
													<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0" width="100%">
														<TR>
															<xsl:attribute name="style">BORDER-TOP: black 1px solid</xsl:attribute> 
															<td >Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /></td>
															<td >Autho :<xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/></td>																																													
															
														</TR>
													</TABLE>
												</TD>-->
												<TD name="EntryBy" COLSPAN="2">Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /></TD>
												<TD >Autho 1 :<xsl:value-of select="AUTHORISED_BY"/>-<xsl:value-of select="AUTHORISED_ON"/></TD>
												<TD COLSPAN="2" >Autho 2 :<xsl:value-of select="AUTHORISED_BY2"/>-<xsl:value-of select="AUTHORISED_ON2"/></TD>																					
												
											</TR>
											<TR >
												<xsl:attribute name="style">BORDER-TOP: black 1px solid</xsl:attribute> 
												<TD colspan="6" style="padding:1px;height:1px;BORDER-TOP: black 1px solid"></TD>
											</TR>											
									<!--</SPAN>
								</TD>
								<TD>
									<xsl:if test="(CAN_RELEASE ='Y')">
									<input type="checkBox" >
									<xsl:attribute name="id">chkStatus</xsl:attribute>
									<xsl:attribute name="name">chkStatus</xsl:attribute>
									<xsl:attribute name="value"><xsl:value-of select="INST_ID" />$<xsl:value-of select="LAST_MODIFIED_ON" /></xsl:attribute>
									<xsl:attribute name="onclick">
											chkStatus_onClick('<xsl:value-of select="BO_STATUS" />',this);
									</xsl:attribute>
									</input>
									</xsl:if>
								</TD>-->
								</font>
							  <!--</TR>-->
							</SPAN>
					</xsl:for-each>
				 <!-- </SPAN> -->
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

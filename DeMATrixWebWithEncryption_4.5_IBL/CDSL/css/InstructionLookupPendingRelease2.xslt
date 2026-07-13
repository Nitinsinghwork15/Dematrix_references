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
  function setReturnValue(CLIENT_ID,InstID,InstCode,boStatus,LastModified,CanModify,CanRelease,HAS_WARNINGS)
  {	document.all("hdnClientId").value=CLIENT_ID;
  retVal.InstID = InstID;
  retVal.LastModified = LastModified;
  retVal.InstructionType = InstCode

  //HAS_WARNINGS
  document.all("hdnHasWarnings").value   = HAS_WARNINGS ;
  document.all("hdnInstId").value  = InstID ;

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
  if(CanRelease == 'Y')
  document.all("cmdReleasePending").disabled  = false;
  else
  document.all("cmdReleasePending").disabled  = true ;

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
	<TD>Inst. Id<br/>Inst. No</TD>
	<TD>Slip No<br/>Sr No</TD>
	<TD>Client Id</TD>
	<TD id="TdTargetClient">Target client</TD>
	<TD id="tdSettlement">Settlement</TD>
	<TD>ISIN</TD>
	<TD>Quantity</TD>
	<TD>Exec Date</TD>
	<TD id="TdValuation">Valuation</TD>
	<TD>Slip Value</TD>
	<TD>Release<br/>
		<input type="checkBox" >
		<xsl:attribute name="id">chkStatusALL</xsl:attribute>
		<xsl:attribute name="name">chkStatusALL</xsl:attribute>
		<xsl:attribute name="value">ALL</xsl:attribute>
	<xsl:attribute name="onclick">SelectAllPendingReleaseCheckBoxes(this.checked)</xsl:attribute>
	</input>
	</TD>
		<TD>Status</TD>
	<TD>Audit Trail Details</TD>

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
'<xsl:value-of select="CAN_RELEASE"/>'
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
'<xsl:value-of select="CAN_RELEASE"/>'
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
		   <TD name="InstId" ><xsl:value-of select="INST_ID" /><br/><xsl:value-of select="INSTRUCTION_NO" /></TD>
		   <TD name="SlipSeries" ><xsl:value-of select="SLIP_SERIES"/><xsl:value-of select="SLIP_NO" /><br/><xsl:value-of select="SLIP_SR_NO" /></TD>
		   <TD name="ClientId" >
				<xsl:value-of select="CLIENT_ID" /><BR/>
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
				<xsl:value-of select="ISIN" /> <BR/>
				<xsl:value-of select="ISIN_NAME" />
			</TD>
		   <TD  ><xsl:value-of select="QUANTITY" /></TD>
			<TD name="ExecDate" ><xsl:value-of select="EXECUTION_DATE1" /></TD>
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
<TD width="55">
<xsl:if test="(CAN_RELEASE ='Y')">
<input type="checkBox" >
<xsl:attribute name="id">chkPendingRelease</xsl:attribute>
<xsl:attribute name="name">chkPendingRelease</xsl:attribute>
  <xsl:choose>
    <xsl:when test="(string-length(substring-before(LAST_MODIFIED_ON,'+')) ='22')">
      <xsl:attribute name="value">
        <xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of select="concat(concat(concat(substring-before(LAST_MODIFIED_ON,'+'),'0'),'+'),substring-after(LAST_MODIFIED_ON,'+'))" />
      </xsl:attribute>
    </xsl:when>
    <xsl:otherwise>
      <xsl:attribute name="value">
        <xsl:value-of select="INST_CODE" />#<xsl:value-of select="INST_ID" />$<xsl:value-of  select="LAST_MODIFIED_ON" />
      </xsl:attribute>
    </xsl:otherwise>
  </xsl:choose>
</input>
</xsl:if>
</TD>
		 
			<TD name="BoStatusDescr" ><xsl:value-of select="BO_STATUS_DESCRIPTION" /></TD>		 
			<TD name="EntryBy" >
						Entry :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" />
						<br/>Autho :<xsl:value-of select="AUTHORISED_BY"/> <xsl:value-of select="AUTHORISED_ON"/>
			</TD>
</TR>
</xsl:for-each>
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

  
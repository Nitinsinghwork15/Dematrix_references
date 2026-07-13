<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
					
function setReturnValue(SlipSeries,SlipNo,InstCode,InstDesc,InstCount,IsLateRcvd,RecdOn,RecvMode,ActualInst,ClientId,ShortName,FirstHolderName,BeneficiaryCategoryCode,BPId,CCId,CCName,FaxIndemnity,ExecutionDate)
{
retVal.SlipSeries =SlipSeries;
retVal.SlipNo =SlipNo;
retVal.InstCode =InstCode;

document.all("hdnInstCode").value = InstCode;
document.all("hdnSlipSeries").value = SlipSeries;
document.all("hdnSlipNo").value =SlipNo;

retVal.InstDesc =InstDesc;
retVal.InstCount =InstCount;
retVal.IsLateRcvd =IsLateRcvd;
retVal.RecdOn =RecdOn;
retVal.ExecutionDate = ExecutionDate;
retVal.RecvMode =RecvMode;
retVal.ActualInst =ActualInst;
retVal.ClientId=ClientId;
retVal.ShortName = ShortName;
retVal.FirstHolderName = FirstHolderName;
retVal.BeneficiaryCategoryCode = BeneficiaryCategoryCode;
retVal.BPId = BPId;
retVal.CCId = CCId;
retVal.CCName = CCName;
retVal.FaxIndemnity=FaxIndemnity;
}
function window_cancel() {
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}
function window_onunload() {
    if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
	window_onunload();
}

</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH rowspan="2">ID</TH>
<TH rowspan="2">SERIES</TH>     
<TH rowspan="2">SLIP NO</TH>     
<TH rowspan="2">INSTRUCTION</TH>
<TH colspan="2">INSTRUCTION</TH>
<TH rowspan="2">RCVD<br/>LATE </TH>
<TH rowspan="2">RECEIVE<br/> MODE</TH>
<TH rowspan="2">CLIENT ID</TH>
<TH rowspan="2">EXECUTION DATE</TH>
<TH rowspan="2">RECEIVED ON</TH>
<TH rowspan="2">ENTRY ON</TH>
<TH rowspan="2">RCVD<br/>AT<br/>HO</TH>
</TR>

<TR>
<TH>COUNT</TH>
<TH>PUNCHED</TH>
</TR>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/INWARD_SLIPS">
 <script> RecordCount = RecordCount + 1; </script>
<!--<xsl:if test="INST_COUNT != ACTUAL_INST_PUNCHED">-->
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="SLIP_SERIES"/>','<xsl:value-of select="SLIP_NO"/>','<xsl:value-of select="INST_CODE"/>','<xsl:value-of select="DESCRIPTION"/>','<xsl:value-of select="INST_COUNT"/>','<xsl:value-of select="IS_LATE_RCVD"/>','<xsl:value-of select="RECEIVED_ON"/>','<xsl:value-of select="RECEIVE_MODE"/>','<xsl:value-of select="ACTUAL_INST_PUNCHED"/>','<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="SHORT_NAME"/>','<xsl:value-of select="FIRST_HOLDER_NAME"/>','<xsl:value-of select="BENEFICIARY_CATEGORY_CODE"/>','<xsl:value-of select="BPID"/>','<xsl:value-of select="CC_ID"/>','<xsl:value-of select="CC_NAME"/>','<xsl:value-of select="FAX_INDEMNITY" />','<xsl:value-of select="EXECUTION_DATE"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="SLIP_SERIES"/>','<xsl:value-of select="SLIP_NO"/>','<xsl:value-of select="INST_CODE"/>','<xsl:value-of select="DESCRIPTION"/>','<xsl:value-of select="INST_COUNT"/>','<xsl:value-of select="IS_LATE_RCVD"/>','<xsl:value-of select="RECEIVED_ON"/>','<xsl:value-of select="RECEIVE_MODE"/>','<xsl:value-of select="ACTUAL_INST_PUNCHED"/>','<xsl:value-of select="CLIENT_ID"/>','<xsl:value-of select="SHORT_NAME"/>','<xsl:value-of select="FIRST_HOLDER_NAME"/>','<xsl:value-of select="BENEFICIARY_CATEGORY_CODE"/>','<xsl:value-of select="BPID"/>','<xsl:value-of select="CC_ID"/>','<xsl:value-of select="CC_NAME"/>','<xsl:value-of select="FAX_INDEMNITY" />','<xsl:value-of select="EXECUTION_DATE"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
window_onunload();
window.close();
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="SLIP_SERIES"/> </TD>
<TD><xsl:value-of select="SLIP_NO"/> </TD>
<TD><xsl:value-of select="DESCRIPTION"/> </TD>
<TD><xsl:value-of select="INST_COUNT"/> </TD>
<TD><xsl:value-of select="ACTUAL_INST_PUNCHED"/> </TD>
<TD>
	<xsl:choose>
	<xsl:when test="IS_LATE_RCVD[. = 'N']">
		No	
	</xsl:when>
	<xsl:otherwise>
		Yes
	</xsl:otherwise>
	</xsl:choose>
</TD>
<TD>
	<xsl:choose>
	<xsl:when test="RECEIVE_MODE[. = 0]">
		By Hand	
	</xsl:when>
	<xsl:when test="RECEIVE_MODE[. = 1]">
		By Fax
	</xsl:when>
	<xsl:otherwise>
		By Branch Fax
	</xsl:otherwise>
	</xsl:choose>
 </TD>
 <TD><xsl:value-of select="CLIENT_ID"/></TD>
<TD><xsl:value-of select="EXECUTION_DATE"/></TD>
<TD><xsl:value-of select="RECEIVED_ON"/>  </TD>
<TD><xsl:value-of select="ENTRY_ON"/>  </TD>
<TD>
 <xsl:choose>	
	<xsl:when test="RCVD_AT_HO[. = 'Y']">
			By 
	<xsl:value-of select="RCVD_AT_HO_BY" /> on 
		<xsl:value-of select="RCVD_AT_HO_DATE" />	
	</xsl:when>
	<xsl:otherwise>
		NO
	</xsl:otherwise>
 </xsl:choose>
</TD>
</font>
</TR> 
<!--</xsl:if>-->
</xsl:for-each>
<TR>
<TD colspan="10" align="center">
<!--input type="button" value="   OK    " class="inputButton" onclick="window_onunload();window.close()"/>
<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" /-->
 </TD>
</TR>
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
  
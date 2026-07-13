<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet" />
<LINK href="css/menu.css" type="text/css" rel="stylesheet" />
<HEAD>
<script>

var retVal = new Object();
var lastRowSelected = null; 

function window_cancel() 
{
	lastRowSelected = null;
    window.returnValue = null;	
    return false;    
}

function Row_ondblclick()
{
	window_onunload()
}

function SetReturnValue(QueryId,GenId,Status,StatusAsOn,QueryDate,GroupName,
	Priority,DP,TotalClients,ProcessedCount,GeneratedCount,EmailSentCount,StartTime,EndTime,AbortReqFlag,
	AbortReqBy,AbortReqOn,AbortOnRemarks,QueryTime)
{
	ClearPopControls();
	document.all("hdnQueryId").value	= QueryId;
	document.all("hdnGenId").value		= GenId;
	document.all("hdnStatus").value		= Status;
	document.all("hdnStatusAsOn").value = StatusAsOn;
	
	document.all("txtQueryIdP").value  = QueryId;
	document.all("txtQueryDate").value = QueryDate;
	document.all("txtGroupName").value = GroupName;
	document.all("txtQueryTime").value = QueryTime;
		
	document.all("trRescheduleDtls").style.display = "none";
	document.all("trRescheduleDtlsTo").style.display = "none";	
	document.all("divPopup").style.display = "none";	
	
	if(Status == "P")
	{
		document.all("cmdReschedule").disabled = false;
		document.all("cmdAbort").disabled = true;
		document.all("cmdAbortReschedule").disabled = true;
	}
	else if(Status == "I")
	{
		document.all("cmdAbort").disabled = false;
		document.all("cmdAbortReschedule").disabled = false;
		document.all("cmdReschedule").disabled = true;
	}
	else if(Status == "C" || Status == "N" ||Status == "E" )
	{
		document.all("cmdAbort").disabled = true;
		document.all("cmdAbortReschedule").disabled = true;
		document.all("cmdReschedule").disabled = true;
	}
}

</script>
</HEAD>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE border="1" >
<THEAD ALIGN="CENTER" BGCOLOR="SILVER" cellpadding="0" cellspacing="0">
	
	<TH>Query Id</TH>
	<TH>Group Name</TH>
	<TH>Query Date Time</TH>
	<TH>Start Time</TH>
	<TH>End Time</TH>
	<TH>Priority</TH>
	<TH>Gen Id</TH>
	<TH>Abort Request</TH>
	<TH>Abort Request By/On</TH>
	<TH>Aborted On Remarks</TH>	
	<TH>Status</TH>	
	<TH>DP</TH>	
	<TH>Total Clients</TH>
	<TH>Processed Count</TH>
	<TH>Generated Count</TH>
	<TH>Email Sent Count</TH>	
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/EmailProcessDetails">
	<TR bgcolor="#aabbcc">
		<xsl:attribute name="onmouseover">//this.bgColor="red";</xsl:attribute>
		<xsl:attribute name="onmouseout">//this.bgColor="#999900";</xsl:attribute>
		<xsl:attribute name="style">cursor:hand</xsl:attribute>
		<xsl:attribute name="onclick">
		
			SetReturnValue('<xsl:value-of select="QUERY_ID" />',
				'<xsl:value-of select="GEN_ID" />',
				'<xsl:value-of select="QUERY_STATUS" />',
				'<xsl:value-of select="CURRENT_DATETIME" />',
				'<xsl:value-of select="QUERY_DATE_TIME" />',
				'<xsl:value-of select="GROUP_NAME" />',
				'<xsl:value-of select="SCHEDULE_PRIORITY" />',				
				'<xsl:value-of select="DP" />',				
				'<xsl:value-of select="TOTAL_CLIENTS" />',
				'<xsl:value-of select="PROCESSED_COUNT" />',
				'<xsl:value-of select="GENERATED_COUNT" />',
				'<xsl:value-of select="EMAIL_SENT_COUNT" />',
				'<xsl:value-of select="START_TIME" />',
				'<xsl:value-of select="END_TIME" />',
				'<xsl:value-of select="ABORT_REQUEST_FLAG" />',
				'<xsl:value-of select="ABORT_REQUESTED_BY" />',
				'<xsl:value-of select="ABORT_REQUESTED_ON" />',
				'<xsl:value-of select="REMARKS" />',
				'<xsl:value-of select="QUERY_TIME" />'
				);
				
			if(lastRowSelected != null)
				lastRowSelected.bgColor="#aabbcc";
			this.bgColor="ButtonFace";
			lastRowSelected = this;
			
		</xsl:attribute>
		<font size="2">
			
			<TD><xsl:value-of select="QUERY_ID"/>  </TD>
			<TD><xsl:value-of select="GROUP_NAME"/>  </TD>
			<TD><xsl:value-of select="QUERY_DATE_TIME"/><br/><xsl:value-of select="QUERY_TIME" /></TD>
			<TD><xsl:value-of select="START_TIME"/></TD>
			<TD><xsl:value-of select="END_TIME"/></TD>
			<TD  align="center">		
				<xsl:choose>
					<xsl:when test="SCHEDULE_PRIORITY[. = 1]">
						Normal 
					</xsl:when>
					<xsl:when test="SCHEDULE_PRIORITY[. = 2]">
						Low
					</xsl:when>
					<xsl:when test="SCHEDULE_PRIORITY[. = 3]">
						High
					</xsl:when>			
				</xsl:choose>
			</TD>
			<TD><xsl:value-of select="GEN_ID"/></TD>
			<TD align="center">
				<xsl:choose>					
					<xsl:when test="ABORT_REQUEST_FLAG[. = 'Y']">
						Yes
					</xsl:when>
					<xsl:when test="ABORT_REQUEST_FLAG[. = 'N']">
						No
					</xsl:when>								
				</xsl:choose>
			</TD>
			<TD><xsl:value-of select="ABORT_REQUESTED_BY"/>
				<br/><xsl:value-of select="ABORT_REQUESTED_ON"/></TD>
			<TD><xsl:value-of select="REMARKS"/></TD>	
			<TD>				
				<xsl:choose>					
					<xsl:when test="QUERY_STATUS[. = 'P']">
						Partialy Completed
					</xsl:when>
					<xsl:when test="QUERY_STATUS[. = 'C']">
						Completed
					</xsl:when>	
					<xsl:when test="QUERY_STATUS[. = 'E']">
						Error
					</xsl:when>	
					<xsl:when test="QUERY_STATUS[. = 'I']">
						InProgress
					</xsl:when>			
				</xsl:choose>
			</TD>	
			<TD><xsl:value-of select="DP"/></TD>			
			<TD align="right"><xsl:value-of select="TOTAL_CLIENTS"/></TD>
			<TD align="right"><xsl:value-of select="PROCESSED_COUNT"/></TD>
			<TD align="right"><xsl:value-of select="GENERATED_COUNT"/></TD>
			<TD align="right"><xsl:value-of select="EMAIL_SENT_COUNT"/></TD>
		</font>
	</TR>	
</xsl:for-each>
</TBODY>
	<tr>
		<td colspan="18">
			<span id="trStatusAsOn" runat="server"></span>
		</td>
	</tr>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  
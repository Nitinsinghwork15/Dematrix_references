<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 

<HEAD>
	<script>
		var lastRowSelected = null;
		var RecordCount =0;
		var User_ID="";

		function setValues(RegNo,ClientId,ClientName,EmailID1,EmailID2,EmailID3,StartDate,EndDate,Remarks,Status,UserId,IsSecondHolder,IsThirdHolder,AccountType,ModificationId)
		{
		document.all("hdnRegistrationNo").value = RegNo;
		document.all("txtClientId").value = ClientId.substring(8,16);
		document.all("txtClientName").value = ClientName;
		document.all("txtEmailId1").value = EmailID1;
		if(IsSecondHolder=='Y')
		{
		document.all("txtEmailId2").value = EmailID2;
		document.all("txtEmailId2").readOnly = false;
		}
		else
		{
		document.all("txtEmailId2").readOnly = true;
		}

		if(IsThirdHolder=='Y')
		{
		document.all("txtEmailId3").value = EmailID3;
		document.all("txtEmailId3").readOnly = false;
		}
		else
		{
		document.all("txtEmailId3").readOnly = true;
		}
		document.all("hdnBeneficiaryType").value = AccountType;
		document.all("hdnModificationId").value = ModificationId;
		document.all("txtStartDate").value = StartDate;
		if(EndDate !="")
		document.all("txtEndDate").value = EndDate;
		else
		document.all("txtEndDate").value = "dd/mm/yyyy";
		document.all("txtRemarks").value  = Remarks;

		document.all("hdnUserId").value =UserId ;
		document.all("cmdUpdate").style.display="inline";
		document.all("cmdCloseService").style.display="inline";
		document.all("cmdAuthorise").style.display = "inline";
		document.all("cmdDelete").style.display = "inline";
		document.all("cmdCancel").style.display = "none";
		document.all("cmdSave").style.display = "none";
		document.all("cmdNew").style.display = "inline";

		if(Status =="1001")
		{
		document.all("cmdSave").disabled = true;
		document.all("cmdAuthorise").disabled = false;
		document.all("cmdDelete").disabled = false;
		document.all("cmdUpdate").disabled = false;
		document.all("cmdCancel").disabled = false;
		document.all("cmdCloseService").disabled = false;
		}
		if(Status =="1002")
		{
		document.all("cmdSave").disabled = true;
		document.all("cmdDelete").disabled = true;
		document.all("cmdAuthorise").disabled = true;
		document.all("cmdUpdate").disabled = true;
		document.all("cmdCancel").disabled = false;
		document.all("cmdCloseService").disabled = false;
		}
		if(Status =="1003")
		{
		document.all("cmdSave").disabled = true;
		document.all("cmdDelete").disabled = true;
		document.all("cmdAuthorise").disabled = true;
		document.all("cmdUpdate").disabled = true;
		document.all("cmdCloseService").disabled = true;
		document.all("cmdCancel").disabled = false;
		}
		if(Status =="1013")
		{
		document.all("cmdSave").disabled = true;
		document.all("cmdDelete").disabled = true;
		document.all("cmdAuthorise").disabled = true;
		document.all("cmdUpdate").disabled = true;
		document.all("cmdCancel").disabled = false;
		document.all("cmdCloseService").disabled = true;
		}
		}
	</script>
</HEAD>

<BODY>
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
	<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
		<TH> CLIENT ID </TH>
		<TH> CLIENT NAME </TH>
		<TH> EMAIL ADDRESS </TH>
		<TH> START DATE </TH>
		<TH> END DATE </TH>
		<TH ALIGN="CENTER"> STATUS </TH>
		<TH WIDTH="20%"> ENTRY BY/ON </TH>
		<TH> REMARKS </TH>
	</THEAD>
<TBODY>
                    
<xsl:for-each select="NewDataSet/GetClients">
<script>
	RecordCount = RecordCount + 1;
</script>
	<TR class="XMLgridRow">	
	<xsl:attribute name="onclick">
		setValues
			(
				"<xsl:value-of select="REGISTRATION_NO" />",
				"<xsl:value-of select="CLIENT_ID" />",
				"<xsl:value-of select="FIRST_HOLDER_NAME" />",
				"<xsl:value-of select="EMAIL_ID1" />",
				"<xsl:value-of select="EMAIL_ID2" />",
				"<xsl:value-of select="EMAIL_ID3" />",
				"<xsl:value-of select="START_DATE" />",
				"<xsl:value-of select="END_DATE" />",						
				"<xsl:value-of select="REMARKS" />",
				"<xsl:value-of select="STATUS" />",
				"<xsl:value-of select="ENTRY_BY" />",
				"<xsl:value-of select="IS_SECOND_HOLDER" />",
				"<xsl:value-of select="IS_THIRD_HOLDER" />",
				"<xsl:value-of select="BENEFICIARY_TYPE" />",
				"<xsl:value-of select="MODIFICATION_ID" />"
		);
		if(lastRowSelected != null)
		lastRowSelected.className="XMLgridRow" ;
		this.className="XMLgridRow_selected";
		lastRowSelected = this;
	</xsl:attribute>	
		<font size="2">		
		<TD> <xsl:value-of select="CLIENT_ID" /> </TD>
		<TD> <xsl:value-of select="FIRST_HOLDER_NAME" /> </TD>
		<TD> <xsl:value-of select="EMAIL_ID1" /> </TD>
		<TD> <xsl:value-of select="START_DATE" /> </TD>
		<TD> <xsl:value-of select="END_DATE" /> </TD>
		<TD ALIGN="CENTER">			
			<xsl:if test="STATUS[. = '1001']" >			
				<!--<input type="checkBox" onclick="onclick">
					<xsl:attribute name="id"><xsl:value-of select="REGISTRATION_NO" />chkStatus</xsl:attribute>
					<xsl:attribute name="name">chkStatus</xsl:attribute>
					<xsl:attribute name="value"><xsl:value-of select="REGISTRATION_NO" /></xsl:attribute>
				</input>-->
				Captured
			</xsl:if>
			<xsl:if test="STATUS[. = '1002']" >Released</xsl:if>			
			<xsl:if test="STATUS[. = '1003']" >Closed</xsl:if>
		</TD>
		<TD>
			<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0" width="100%">
					<TR>
						<td>							
							<xsl:if test="(ENTRY_BY != '')">
								Entry By:<xsl:value-of select="ENTRY_BY"/> On: <xsl:value-of select="ENTRY_ON"/>
							</xsl:if>
							<xsl:if test="ENTRY_BY[. = '']" ></xsl:if>																			
						</td>
					</TR>
					<TR>
						<td>							
							<xsl:if test="(AUTHORIZED_BY != '')">
								Autho By:<xsl:value-of select="AUTHORIZED_BY"/> On: <xsl:value-of select="AUTHORIZED_ON"/>
							</xsl:if>
							<xsl:if test="AUTHORIZED_BY[. = '']" ></xsl:if>																			
						</td>
					</TR>	
					
			</TABLE>
		</TD>		
		<TD><xsl:value-of select="REMARKS" /></TD>
		</font>
	</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Record(s) found.</span>
<script>
if(RecordCount == 0)
{
	document.all("ResultSpan").style.display="inline";
}
</script>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
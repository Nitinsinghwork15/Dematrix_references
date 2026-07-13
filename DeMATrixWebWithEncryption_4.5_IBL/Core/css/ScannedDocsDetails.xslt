<?xml version="1.0" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HTML> 
<script>
	var lastRowSelected = null;
	function SetReturnValue(Ctrl,DocSrNo,ScannedBy,AuthorisedBy,Status)
	{			
		var rowId = Ctrl.id;
		var optCtrlId = "optDocSrNo" + rowId;									
		document.all(optCtrlId).checked = true;		
				
		document.all("hdnScannedBy").value		= "";
		document.all("hdnAuthorisedBy").value   = "";
		document.all("hdnDocSrNo").value		= DocSrNo;
		document.all("hdnScannedBy").value		= ScannedBy;
		document.all("hdnAuthorisedBy").value   = AuthorisedBy;
									
		if( document.all("hdnUserId").value  == ScannedBy)
		{			
			document.all("cmdAuthorise").disabled = true;
			document.all("cmdReject").disabled = true;
		}
		else
		{		
			if(Status == "1002")
			{
				document.all("cmdAuthorise").disabled = true;
				document.all("cmdReject").disabled = true;
			}			
			if(Status == "1003" )
			{
				document.all("cmdReject").disabled    = true;
				document.all("cmdAuthorise").disabled = true;
			}
			if(Status == "1001")
			{
				document.all("cmdAuthorise").disabled = false;
				document.all("cmdReject").disabled    = false;
			}			
		}
	}	
</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<TR BGCOLOR="SILVER">
	<TD>ID</TD>
	<TD>Doc SrNo</TD>	
	<TD>Recieved From Id</TD>
	<TD>Depository</TD>
	<TD>Doc Type</TD>
	<TD>App Form No</TD>
	<TD >Remarks</TD>
	<TD>Status</TD>
	<TD>Rejection Remarks</TD>
	<TD width="18%">Entry By/On</TD>	
	<TD width="18%">Authorised By/On</TD>
	<TD>Select</TD>	
</TR>
<TBODY>
<xsl:for-each select="NewDataSet/SCAN_DOCS">
<TR bgcolor="#aabbcc">
<xsl:attribute name="id"><xsl:value-of select="DOC_SR_NO"/></xsl:attribute>
<xsl:attribute name="style">cursor:hand</xsl:attribute>
<xsl:attribute name="onclick">SetReturnValue(this,'<xsl:value-of select="DOC_SR_NO"/>','<xsl:value-of select="ENTRY_BY"/>','<xsl:value-of select="AUTHORISED_BY"/>','<xsl:value-of select="STATUS"/>');
	if(lastRowSelected != null)
		lastRowSelected.bgColor="#aabbcc";
	this.bgColor="ButtonFace";
	lastRowSelected = this;
</xsl:attribute>
<font size="2">
	<TD><xsl:value-of select="ID"/></TD>
	<TD><xsl:value-of select="DOC_SR_NO"/></TD>	
	<TD><xsl:value-of select="RECEIVED_FROM_ID"/> </TD>
	<TD align="center"><xsl:value-of select="DEPOSITORY"/></TD>
	<TD><xsl:value-of select="DOC_TYPE"/></TD>
	<TD><xsl:value-of select="APP_FORM_NO"/></TD>
	<TD><xsl:value-of select="REMARKS"/></TD>
	<td align="center">
        <xsl:choose>
			<xsl:when test="STATUS[. = 1001]">
				Captured 
			</xsl:when>
			<xsl:when test="STATUS[. = 1002]">
				Released
			</xsl:when>
			<xsl:when test="STATUS[. = 1003]">
				Rejected
			</xsl:when>			
		</xsl:choose>
    </td>
	<TD><xsl:value-of select="REJECTION_REMARKS"/></TD>
	<td align="left">
        <xsl:choose>
				<xsl:when test="ENTRY_BY[. != '']">
					By:<xsl:value-of select="ENTRY_BY"/>
				</xsl:when>													
			</xsl:choose>
			<xsl:choose>
				<xsl:when test="ENTRY_ON[. != '']">
					On:<xsl:value-of select="ENTRY_ON"/>
				</xsl:when>
		</xsl:choose>
    </td>
    <td align="left">
        <xsl:choose>
				<xsl:when test="AUTHORISED_BY[. != '']">
					By:<xsl:value-of select="AUTHORISED_BY"/>
				</xsl:when>													
			</xsl:choose>
			<xsl:choose>
				<xsl:when test="AUTHORISED_ON[. != '']">
					On:<xsl:value-of select="AUTHORISED_ON"/>
				</xsl:when>
		</xsl:choose>
    </td>	
	<TD>		
		<INPUT TYPE="radio">														
				<xsl:attribute name="id">optDocSrNo<xsl:value-of select="DOC_SR_NO"/></xsl:attribute>										
				<xsl:attribute name="name">optDocSrNo</xsl:attribute>															
		</INPUT>				
	</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>

  
  
<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
	var lastRowSelected = null; 	
	var RecordCount =0;	
	function setValues(ClientId,RejID)
	{			
		document.all("hdnClientId").value = ClientId;
		document.all("hdnRefRejId").value = RejID;	
		document.all("cmdViewDetails").disabled = false;			
	}
</script>
<HEAD>	
</HEAD>

<BODY>
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
	<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
		<TH> Client Id </TH>
		<TH WIDTH="25%"> Client Name</TH>
		<TH WIDTH="8%"> Statement Count </TH>
		<TH> Last Follow up Details </TH>
		<TH WIDTH="20%"> Action Taken Details </TH>		
	</THEAD>
	<TBODY>
		                
		<xsl:for-each select="NewDataSet/GetClients">	
		<script> RecordCount = RecordCount + 1; </script>	
		<TR class="XMLgridRow">	
		<xsl:attribute name="onclick">
		setValues
			(
				"<xsl:value-of select="CLIENT_ID" />",
				"<xsl:value-of select="REFERENCE_REJECTION_ID" />"								
			);
		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow";		
		this.className="XMLgridRow_selected";
		lastRowSelected = this; 
		
		</xsl:attribute>		
			<TD ALIGN="CENTER"> <xsl:value-of select="CLIENT_ID" /> </TD>
			<TD> <xsl:value-of select="CLIENT_NAME" /> </TD>
			<TD> <xsl:value-of select="REJECTED_STATEMENT_CNT" /> </TD>
			<td >
			<table>	
				<tr >
					<td >
						<xsl:if test="FOLLOWUP_ID[. != '']" >	
							<B>Followup Id:</B><xsl:value-of select="FOLLOWUP_ID" />
						</xsl:if>
						<xsl:if test="FOLLOWUP_CNT[. != 0]" >
							<B>  Count:</B><xsl:value-of select="FOLLOWUP_CNT" />
						</xsl:if>
						<xsl:if test="FOLLOWUP_BY[. != '']" >
							<B>  By:</B><xsl:value-of select="FOLLOWUP_BY" />
						</xsl:if>
						<xsl:if test="FOLLOWUP_ON[. != '']" >
							<B>  On:</B><xsl:value-of select="FOLLOWUP_ON" />
						</xsl:if>
					</td>
				</tr>
				<tr>				
					<td>
					<xsl:if test="FOLLOWUP_REMARKS[. != '']" >
					<B>Remark:</B><xsl:value-of select="FOLLOWUP_REMARKS" />
					</xsl:if>
					</td>
				</tr>
				</table>
			</td>
				<TD>
					<xsl:if test="STATEMENT_DISPATCH[. = 'Allowed']" >	
						<B><xsl:value-of select="STATEMENT_DISPATCH" /></B>				
						[Activated By:<xsl:value-of select="DISPATCH_ACTIVATED_BY" />
						On:<xsl:value-of select="DISPATCH_ACTIVATED_ON" />]
					</xsl:if>
					<xsl:if test="STATEMENT_DISPATCH[. = 'Stopped']" >	
						<B><xsl:value-of select="STATEMENT_DISPATCH" /></B>					
						[Deactivated By:<xsl:value-of select="DISPATCH_DEACTIVATED_BY" />
						On:<xsl:value-of select="DISPATCH_DEACTIVATED_ON" />]
					</xsl:if>
				</TD>												
		</TR>
		</xsl:for-each>
	</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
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

  
  
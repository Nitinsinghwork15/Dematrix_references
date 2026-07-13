<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
	var lastRowSelected = null; 	
	var RecordCount =0;	
	function setValues(FollowUpRemark,FollowUpDate,LastModifiedOn,FollowUpId)
	{	
					
		document.all("txtFollowUpRemarks").value = FollowUpRemark;				
		if(FollowUpDate != "")
			document.all("txtFollowUpDate").value =FollowUpDate ;
		else
			document.all("txtFollowUpDate").value ="dd/mm/yyyy";		
		
		document.all("hdnLastModifiedOn").value =LastModifiedOn ;
		document.all("hdnFollowupID").value = FollowUpId;	
				
		document.all("cmdDelete").style.display="inline";
		document.all("hdnCommandType").value = "Update";
		document.all("cmdSaveFollowupDtls").value="Update";
		document.all("cmdSaveDispatchDtls").value="Update";	
		if(FollowUpDate != "")
		{
			document.all("txtFollowUpDate").readOnly = true;
		}			
	}		
</script>
<HEAD><B>Follow Up Details</B></HEAD>

<BODY>
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
	<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
		<TH WIDTH="10%"> Date </TH>
		<TH WIDTH="25%"> By </TH>		
		<TH> Follow up Details/Remarks</TH>			
	</THEAD>
	<TBODY>
		                
		<xsl:for-each select="NewDataSet/GetStmtDtls3">	
		<script> RecordCount = RecordCount + 1; </script>	
		<TR class="XMLgridRow">	
		<xsl:attribute name="onclick">					
		setValues(
			"<xsl:value-of select="FOLLOWUP_REMARKS" />",			
			"<xsl:value-of select="FOLLOWUP_ON" />",			
			"<xsl:value-of select="LAST_MODIFIED_ON" />",
			"<xsl:value-of select="FOLLOWUP_ID" />"																						
		);	
		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow";		
		this.className="XMLgridRow_selected";
		lastRowSelected = this; 
		
		</xsl:attribute>		
			<TD> <xsl:value-of select="FOLLOWUP_ON" /> </TD>
			<TD> <xsl:value-of select="FOLLOWUP_BY" /> </TD>					
			<TD> <xsl:value-of select="FOLLOWUP_REMARKS" /></TD>					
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

  
  
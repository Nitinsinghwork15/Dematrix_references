<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
	var lastRowSelected = null; 	
	var RecordCount =0;		
</script>
<HEAD>
	<B>Undelivered Statement History</B>
</HEAD>

<BODY>
<font size="1">
<TABLE BORDER="1" WIDTH="100%"> 
	<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
		<TH WIDTH="10%"> Entry Date </TH>
		<TH WIDTH="25%"> By </TH>
		<TH WIDTH="8%"> Month </TH>
		<TH> Delivery Failure Remarks/Reason </TH>			
	</THEAD>
	<TBODY>
		                
		<xsl:for-each select="NewDataSet/GetStmtDtls2">	
		<script> RecordCount = RecordCount + 1; </script>	
		<TR class="XMLgridRow">	
		<xsl:attribute name="onclick">				
		if(lastRowSelected != null)
			lastRowSelected.className="XMLgridRow";		
		this.className="XMLgridRow_selected";
		lastRowSelected = this; 
		
		</xsl:attribute>		
			<TD> <xsl:value-of select="ENTRY_ON" /> </TD>
			<TD> <xsl:value-of select="ENTRY_BY" /> </TD>
			<TD> <xsl:value-of select="STATEMENT_MONTH_YEAR" /> </TD>			
			<TD> <xsl:value-of select="DISPATCH_FAILURE_REASON" /></TD>					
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

  
  
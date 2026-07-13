<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var IdNo="1";
var Mode = "" ;
					
function setReturnValue()
{
	//document.all("hdnBatchNo").value=BatchNo;
	//document.all("hdnLocationId").value=LocationId;
}


					
</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Inward No</TH> 
	<TH>Status Description</TH>
	<TH>Operational Status</TH>
	<TH>Status Change Date</TH> 
	<TH>Status Changed by User</TH>
	<TH>Remarks</TH>	
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DTS_StatusDetails">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue();
/*if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;*/
</xsl:attribute>
<font size="2">

	<TD><xsl:value-of select="INWARD_SR_NO"/> </TD>
	<TD><xsl:value-of select="DOCUMENT_STATUS_DESC"/> </TD>
	<TD><xsl:value-of select="OPERATIONAL_STATUS_DESC"/></TD>
	<TD><xsl:value-of select="MODIFIED_ON"/></TD>
	<TD><xsl:value-of select="MODIFIED_BY"/></TD>
	<TD><xsl:value-of select="REMARKS"/></TD>
	
	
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

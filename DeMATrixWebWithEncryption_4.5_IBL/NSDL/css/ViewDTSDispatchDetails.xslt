<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script>
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var drn="";
var User_ID="";
var RlsCount = 0 ;
var Mode = "" ;
					
function setReturnValue(BatchNo,LocationId)
{
	document.all("hdnBatchNo").value=BatchNo;
	//document.all("hdnLocationId").value=LocationId;
}
					


</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Location</TH> 
	<TH>Dispatch Batch No.</TH>
	<TH>No. of Documents</TH> 
	<TH>Dispatch User</TH>
	<TH>Dispatch Date</TH>
	<TH></TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DTS_HO_DETAILS">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="BATCH_NO"/>','<xsl:value-of select="LOCATION_CODE"/>');
/*if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;*/
</xsl:attribute>
<font size="2">

	<TD><xsl:value-of select="LOCATION_CODE"/> </TD>
	<TD><xsl:value-of select="BATCH_NO"/> </TD>
	<TD><xsl:value-of select="NO_OF_DOCS"/></TD>
	<TD><xsl:value-of select="DISPATCH_BY"/></TD>
	<TD><xsl:value-of select="DISPATCH_ON"/></TD>
	<TD><input type="button" value="Accept/Reject" class="inputButton"  >
	<xsl:attribute name="onclick">AcceptReject_onClick('<xsl:value-of select="BATCH_NO"/>')</xsl:attribute>
	</input></TD>
	
	
	
	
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

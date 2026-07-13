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
					
function setReturnValue(InwardNo,LocationId)
{
	
	
	document.all("cmdModify").style.display = "inline";
	document.all("cmdViewStatusChange").style.display = "inline";
	/*if(InstType == "Inter Depository")
	{
		InstType="D";
	}
	if(InstType == "Account Transfer")
	{
		InstType="E";
	}
	document.all("hdnInstId").value=InstType;
	document.all("hdnSlipSeries").value=SlipSeries;
	document.all("hdnSlipNo").value=SlipNo;
	document.all("hdnTransmissionNo").value=TransmissionNo;*/
	document.all("hdnInwardId").value=InwardNo;
	document.all("hdnLocationId").value=LocationId;
}
					


</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Inward ID</TH> 
	<TH>Branch Code</TH> 
	<TH>Document Type / Description</TH>   
	<TH>Document Received from ID / Description</TH> 
	<TH>Status</TH>   
	<TH>Operational Status</TH>
	<TH>Entry User / Date</TH>
	<TH>Dispatch Batch No.</TH>
	<TH>Dispatch User / Date</TH>
	<TH>Received at HO User / Date</TH>
	<TH>Remarks</TH>
	
	
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DTS_DETAILS">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="INWARD_SR_NO"/>','<xsl:value-of select="LOCATION_ID"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">

	<TD><xsl:value-of select="INWARD_SR_NO"/> </TD>
	<TD><xsl:value-of select="LOCATION_ID"/> </TD>
	<TD><xsl:value-of select="DOCUMENT_TYPE_CODE"/> / <xsl:value-of select="DOC_TYPE_DESC"/></TD>
	<TD><xsl:value-of select="RECEIVED_FROM_ID"/>/<xsl:value-of select="RECEIVED_FROM_DESC"/></TD>
	<TD><xsl:value-of select="DOCUMENT_STATUS_DESC"/></TD>
	<TD><xsl:value-of select="DESCRIPTION"/></TD>
	<TD><xsl:value-of select="ENTRY_BY"/> / <xsl:value-of select="ENTRY_ON"/> </TD>
	<TD><xsl:value-of select="BATCH_NO"/> </TD>
	<td> <xsl:if test='string-length(DISPATCH_BY)!=0'>
	<xsl:value-of select="DISPATCH_BY"/> / <xsl:value-of select="DISPATCH_ON"/>
	</xsl:if>
	</td>
	<td><xsl:choose>
		<xsl:when test="ACCREJFLAG[. = 'R']">
			Rejected-<xsl:value-of select="RECEIVED_AT_HO_BY"/> / <xsl:value-of select="RECEIVED_AT_HO_ON"/>
		</xsl:when>				
		<xsl:otherwise>
		<xsl:if test='string-length(RECEIVED_AT_HO_BY)!=0'>
		<xsl:value-of select="RECEIVED_AT_HO_BY"/> / <xsl:value-of select="RECEIVED_AT_HO_ON"/>
		</xsl:if>
		</xsl:otherwise>
	</xsl:choose>
	</td>
	<TD><xsl:value-of select="REMARK"/></TD>
	
	
	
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

  
  
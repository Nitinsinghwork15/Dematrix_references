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

function chkAccept(mCtrl)
{
	document.all["chkAcc"+mCtrl.value].checked = true;
	document.all["chkRej"+mCtrl.value].checked = false;
}
function chkReject(mCtrl)
{
	document.all["chkRej"+mCtrl.value].checked = true;
	document.all["chkAcc"+mCtrl.value].checked = false;
}
					
</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Select</TH>
	<TH>Document Type</TH> 
	<TH>Document Received from Type</TH>
	<TH>Inward ID</TH> 
	<TH>Inward User ID</TH>
	<TH>Date of Inward</TH>
	<TH>Application form no</TH>
	<TH>Aceepted Rejected flag</TH>
	
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DTS_BatchDetails">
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
	<TD>
	<xsl:choose>
		<xsl:when test="HO_ACCEPTED_REJECTED_FLAG[. = 'A']">
		</xsl:when>				
		<xsl:when test="HO_ACCEPTED_REJECTED_FLAG[. = 'R']">
		</xsl:when>				
		<xsl:otherwise>
		<input type="checkbox" >
		<xsl:attribute name="name">chkDelete</xsl:attribute>
		<xsl:attribute name="id">chkDelete<xsl:value-of select="INWARD_ID"/>	</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="INWARD_ID"/></xsl:attribute>
		</input>
		</xsl:otherwise>
	</xsl:choose>
		
	</TD>
	<TD><xsl:value-of select="DOCUMENT_TYPE_DESC"/> </TD>
	<TD><xsl:value-of select="DOCUMENT_FROM_DESC"/> </TD>
	<TD><xsl:value-of select="INWARD_ID"/></TD>
	<TD><xsl:value-of select="ENTRY_BY"/></TD>
	<TD><xsl:value-of select="ENTRY_ON"/></TD>
	<TD><xsl:value-of select="APP_FORM_NO"/></TD>
	<TD>
	<xsl:choose>
		<xsl:when test="HO_ACCEPTED_REJECTED_FLAG[. = 'A']">
		Accepted
		</xsl:when>				
	</xsl:choose>
	<xsl:choose>
		<xsl:when test="HO_ACCEPTED_REJECTED_FLAG[. = 'R']">
		Rejected
		</xsl:when>				
	</xsl:choose>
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

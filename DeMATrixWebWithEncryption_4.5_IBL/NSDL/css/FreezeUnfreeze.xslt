<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var iSelectionCount=0;
var lastRowSelected = null; 
function setValues(RequestId, BoStatus)
{
	document.all("hdnRequestId").value = RequestId;
	if(BoStatus != 1001)
	{
		document.all("cmdModify").disabled = true;
	}
	else
	{
		document.all("cmdModify").disabled = false;
	}
	
}
</script>
</HEAD>
<BODY >
<font size="1">
<TABLE border="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>Request Id</TH>
<TH>ClientId</TH>
<TH>First Holder Name</TH>
<TH>Start Date</TH>
<TH>End Date</TH>
<TH>Freeze Status</TH>
<TH>Remarks</TH>
<TH>BO Status</TH>
<TH>Entry By</TH>
<TH>Entry On</TH>
<TH>Autho By</TH>
<TH>Autho On</TH>
<TH> 	
			<input type="checkBox" >
			<xsl:attribute name="id">chkStatusALL</xsl:attribute>
			<xsl:attribute name="name">chkStatusALL</xsl:attribute>
			<xsl:attribute name="value">ALL</xsl:attribute>
			<xsl:attribute name="onclick">SelectAll(this.checked)</xsl:attribute>
			</input>
</TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/FreezeDetails">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand</xsl:attribute>
<xsl:attribute name="onclick">setValues('<xsl:value-of select="REQUEST_ID"/>','<xsl:value-of select="BO_STATUS"/>');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<TD><xsl:value-of select="REQUEST_ID"/></TD>
<TD><xsl:value-of select="CLIENT_ID"/></TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME"/></TD>
<TD><xsl:value-of select="FREEZE_ACTIVATION_DATE"/></TD>
<TD><xsl:value-of select="FREEZE_EXPIRY_DATE"/></TD>
<TD><xsl:value-of select="FREEZE_STATUS"/></TD>
<TD><xsl:value-of select="REMARKS"/></TD>
<TD><xsl:value-of select="BO_STATUS_DESCRIPTION"/>  
<xsl:if test="(BO_STATUS ='1013')" >
	<input type="Button" class="inputbutton">
	<xsl:attribute name="value">Reason(s)</xsl:attribute>
	<xsl:attribute name="onclick">alert("Rejection Reason(s) :\n<xsl:value-of select="REJ_REASON_DESCRIPTION"/>");</xsl:attribute>
	</input>
</xsl:if>
</TD>
<TD><xsl:value-of select="ENTRY_BY"/></TD>
<TD><xsl:value-of select="ENTRY_ON"/></TD>
<TD><xsl:value-of select="AUTHO_BY"/></TD>
<TD><xsl:value-of select="AUTHO_ON"/></TD>
<TD> 
<xsl:if test="(DISPLAY_CHECK_BOX ='Y')" >
	<input type="checkBox" >
	<xsl:attribute name="id">chkRequest</xsl:attribute>
	<xsl:attribute name="name">chkRequest</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="REQUEST_ID" /></xsl:attribute>
	<xsl:attribute name="onclick">chkRequest_Onclick('<xsl:value-of select="REQUEST_ID" />',this.checked);</xsl:attribute>
	<xsl:attribute name="title">'<xsl:value-of select="REQUEST_ID" />'</xsl:attribute>
	</input>
</xsl:if>
</TD>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</BODY>
</xsl:template>
</xsl:stylesheet>
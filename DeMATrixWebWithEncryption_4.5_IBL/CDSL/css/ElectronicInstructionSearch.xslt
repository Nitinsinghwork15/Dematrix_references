<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HEAD>
<script>
	var RecordCount = 0;
	var lastRowSelected = null; 
	function setReturnValue(sRefNo,sFileName)
	{
		document.all("hdnRefNo").value = sRefNo;
		document.all("hdnFileName").value = sFileName;
	}
</script>
</HEAD>
<span id="ResultSpan" style="display:none" class="labelerror">No Records Found</span>
<font size="1">
<table>
<tr>
<td>
<TABLE BORDER="1" width="100%" id="tblValidRecords">
	<THEAD ALIGN="CENTER" width="100%" BGCOLOR="SILVER" >
		<TH>ID</TH>
		<TH>File Format</TH>
		<TH>Operation Mode</TH>
		<TH>File Name</TH>
		<TH>File Description</TH>
		<TH>Total Records</TH>
		<TH>Successful Records</TH>
		<TH>Rejected Records</TH>
	</THEAD>
	<TBODY>
	<xsl:for-each select="NewDataSet/ELECTRONIC_INST">
		<TR class="XMLgridRow" align="center">
			<xsl:attribute name="onmouseover">//this.bgColor="red";</xsl:attribute>
			<xsl:attribute name="onmouseout">//this.bgColor="#999900";</xsl:attribute>
			<xsl:attribute name="style">cursor:hand</xsl:attribute>
			<xsl:attribute name="onclick">
				setReturnValue('<xsl:value-of select="REF_NO"/>','<xsl:value-of select="FILE_NAME"/>');
				if(lastRowSelected != null) lastRowSelected.className = "XMLgridRow";
				this.className = "XMLgridRow_selected";
				lastRowSelected = this;
			</xsl:attribute>
			<font size="2">
				<TD><xsl:value-of select="REF_NO"/></TD>
				<TD><xsl:value-of select="FILE_FORMAT"/></TD>
				<TD><xsl:value-of select="OPERATION_MODE"/></TD>
				<TD><xsl:value-of select="FILE_NAME"/></TD>
				<TD><xsl:value-of select="FILE_DESCRIPTION"/></TD>
				<TD><xsl:value-of select="NO_OF_RECS"/></TD>
				<TD><xsl:value-of select="NO_OF_SUC_RECS_IMPORT"/></TD>
				<TD><xsl:value-of select="NO_OF_REJ_RECS_IMPORT"/></TD>
			</font>
		</TR>
		<script>
			RecordCount = RecordCount + 1;
		</script>
	</xsl:for-each>
	</TBODY>
</TABLE>
</td>
</tr>
</table>
<script>
if(RecordCount == 0)
{
	document.all("ResultSpan").style.display = "block";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>
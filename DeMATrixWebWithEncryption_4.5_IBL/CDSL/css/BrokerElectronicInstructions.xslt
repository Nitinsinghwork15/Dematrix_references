<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">

<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
var RecordCount =0;


function setReturnValue()
{
//document.all("cmdSave").style.display	="none";
//document.all("txtISIN").value = ISIN;

}


</script>
</HEAD>
<font size="1">
<TABLE>
	<TR>
		<TD>
			<B>SUMMARY</B>
		</TD>
	</TR>
	<TR>
		<TD>
		</TD>
	</TR>
	<TR>
		<TD>
			<B>ERROR DETAILS</B>
		</TD>
	</TR>
	<TR>
		<TD>
			<TABLE BORDER="1" width="100%" >
				<THEAD ALIGN="CENTER" BGCOLOR="SILVER" >
					<TD>RECORD TYPE</TD>
					<TD>LINE NO</TD>
					<TD>ERROR</TD>
				</THEAD>
				<xsl:attribute name="style"></xsl:attribute>
				<xsl:for-each select="NewDataSet/Table1">
					<TR class="XMLgridRow">
						<TD> <xsl:value-of select="RECORD_TYPE"/></TD>
						<TD> <xsl:value-of select="LINE_NO"/></TD>
						<TD> <xsl:value-of select="ERROR"/></TD>
					</TR>
				</xsl:for-each>
			</TABLE>
		</TD>
	</TR>
	<TR>
		<TD>
			<B>INSTRUCTION DETAILS</B>
		</TD>
	</TR>
	<TR>
		<TD>
			<TABLE>
				<TR>
					<td>
						<TABLE BORDER="1" width="100%" id="tblValidRecords">
							<THEAD ALIGN="CENTER" BGCOLOR="SILVER" >
								<TH> ERROR FLAG </TH>
								<TH> SLIP NO</TH>
								<TH> INST ID </TH>
								<TH> INST TYPE </TH>
								<TH> LINE NO</TH>
								<TH> CLR HOUSE ID</TH>
								<TH> EXG ID</TH>
								<TH> CM ID </TH>
								<TH> NAME </TH>
								<TH> ISIN </TH>
								<TH> ISIN SHORT NAME</TH>
								<TH> QUANTITY </TH>
								<TH> SETTLEMENT</TH>
								<TH> CLIENT ID </TH>
							</THEAD>
							<TBODY>
								<xsl:for-each select="NewDataSet/Table">
									<script> RecordCount = RecordCount + 1; </script>
									<TR class="XMLgridRow">
										<xsl:attribute name="style">cursor:hand</xsl:attribute>
										<font size="2">
											<TD><xsl:value-of select="IS_ERROR"/></TD>
											<TD><xsl:value-of select="SLIP_NO"/></TD>
											<TD><xsl:value-of select="INST_ID"/></TD>
											<TD><xsl:value-of select="INST_TYPE"/></TD>
											<TD><xsl:value-of select="LINE_NO"/></TD>
											<TD><xsl:value-of select="CLEARING_HOUSE_ID"/></TD>
											<TD><xsl:value-of select="EXCHANGE_ID"/></TD>
											<TD><xsl:value-of select="CM_ID"/></TD>
											<TD><xsl:value-of select="FIRST_HOLDER_NAME"/></TD>
											<TD><xsl:value-of select="ISIN"/></TD>
											<TD><xsl:value-of select="COMPANY_NAME"/></TD>
											<TD><xsl:value-of select="QUANTITY"/></TD>
											<TD><xsl:value-of select="SETTLEMENT_NO"/></TD>
											<TD><xsl:value-of select="CLIENT_ID"/></TD>
										</font>
									</TR>
								</xsl:for-each>
							</TBODY>
						</TABLE>
					</td>
				</TR>
				<TR>
					<TD>
					</TD>
				</TR>
			</TABLE>
		</TD>
	</TR>
</TABLE>

<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
document.all("ResultSpan").style.display="block";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>  
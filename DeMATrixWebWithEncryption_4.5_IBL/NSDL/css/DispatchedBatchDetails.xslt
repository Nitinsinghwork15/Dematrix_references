<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script> var lastRowSelected = null; 

function setReturnValue(BatchNo)
{
	document.all("hdnBatchNo").value=BatchNo;
	document.all("cmdViewReport").style.display="inline";
	document.all("cmdViewDetails").style.display="inline";
}

</script> 
	<font size="1">
		<TABLE BORDER="1" WIDTH="100%">
			<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
				<TR>
					<TD>
						<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
							<TR ALIGN="left" BGCOLOR="SILVER">
								
								<TD><B>Dispatch Batch No </B></TD>
								<TD><B>Dispatch User / Date</B></TD>
								<!--<TD><B>Dispatch Confirm By /Date</B></TD>-->
								<TD id="tdReceiptMode"><B>Received at HO User By / Date</B></TD>
								
								
							</TR>
							<xsl:for-each select="NewDataSet/DispatchToHODetails">
								<TR class="XMLgridRow">
									<xsl:attribute name="onmouseover">//this.bgColor="red";
									</xsl:attribute>
									<xsl:attribute name="onmouseout">//this.bgColor="#999900";
									</xsl:attribute>
									<xsl:attribute name="style">cursor:hand
									</xsl:attribute>
									<xsl:attribute name="onclick">
									setReturnValue('<xsl:value-of select="HO_DISPATCH_NO"/>');
										if(lastRowSelected != null)
										lastRowSelected.className="XMLgridRow";
										this.className="XMLgridRow_selected";
										lastRowSelected = this; 
										
									</xsl:attribute>
									
									<TD ><xsl:value-of select="HO_DISPATCH_NO" /></TD>
									<TD ><xsl:value-of select="ENTRY_BY" /> / <xsl:value-of select="ENTRY_ON" /></TD>
									<TD><xsl:if test='string-length(HO_RECEIVED_BY)!=0'>
									<xsl:value-of select="HO_RECEIVED_BY"/> / <xsl:value-of select="HO_RECEIVED_ON"/>
									</xsl:if>
									</TD>
									
								</TR>	
									
							
							
							</xsl:for-each>
							
						</TABLE>
					</TD>	
				</TR>
			</THEAD>
		</TABLE>
	</font>	
</xsl:template>	

</xsl:stylesheet>

  
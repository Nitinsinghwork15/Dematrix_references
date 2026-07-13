<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script> var lastRowSelected = null; </script> 
	<font size="1">
		<TABLE BORDER="1" WIDTH="100%">
			<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
				<TR>
					<TD>
						<TABLE BORDER="1" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
							<TR ALIGN="left" BGCOLOR="SILVER">
								<TD> 
									<input type="checkBox" >
									<xsl:attribute name="id">chkStatusALL</xsl:attribute>
									<xsl:attribute name="name">chkStatusALL</xsl:attribute>
									<xsl:attribute name="value">ALL</xsl:attribute>
									<xsl:attribute name="onclick">SelectAllDocuments(this.checked)</xsl:attribute>
									</input>
								</TD>
								<TD><B>Document Type</B></TD>
								<TD><B>Document Received From Type</B></TD>
								<TD><B>Inward Id</B></TD>
								<TD><B>Inward User Id</B></TD>
								<TD><B>Inward Date</B></TD>
								<TD><B>Application Form No</B></TD>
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
										if(lastRowSelected != null)
										lastRowSelected.className="XMLgridRow";
										this.className="XMLgridRow_selected";
										lastRowSelected = this; 
										
									</xsl:attribute>
									<TD>
										<input type="checkBox" >
											<xsl:attribute name="id">chkDocuments<xsl:value-of select="INWARD_SR_NO" /></xsl:attribute>
											<xsl:attribute name="name">chkDocuments</xsl:attribute>
											<xsl:attribute name="value"><xsl:value-of select="INWARD_SR_NO" /></xsl:attribute>
										</input>
									</TD>
									<TD ><xsl:value-of select="DOCUMENT_TYPE_DESC" /></TD>
									<TD ><xsl:value-of select="DOCUMENT_FROM_DESC" /></TD>
									<TD ><xsl:value-of select="INWARD_SR_NO" /></TD>
									<TD ><xsl:value-of select="ENTRY_BY" /></TD>
									<TD ><xsl:value-of select="ENTRY_ON" /></TD>
									<TD ><xsl:value-of select="APP_FORM_NO" /></TD>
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

  
<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML>
<script type="text/javascript">
var RecordCount =0;
//var RetVal = new Object();
var lastRowSelected1 = null; 
var lastRowSelected2 = null; 
var lastRowSelected3 = null; 
function setReturnYearValue(year)
{
	document.all("hdnYear").value=year;
}
function setReturnNsdlDpValue(nsdldp)
{
	document.all("hdnNsdlDp").value=nsdldp;
}
function setReturnCdslDpValue(cdsldp) 
{
	document.all("hdnCdslDp").value=cdsldp;
}



</script>

	<BODY>
		<FONT size="1">
			
			<TABLE id="tblMultiYearDP"  BGCOLOR="white" border="0"  width="100%" cellpadding="1">
				<TR align="center" bordercolor="white" ><td colspan="5" > <font color="blue"><b>Financial Year &amp; DP Id Selection </b></font> <br/></td>						
				</TR>
				<TR align="center">
					
					<TD valign="TOP">					
					</TD>
					
					<TD valign="TOP">					
					</TD>
					
				</TR>				
				<TR>
					<TD valign="TOP">						
						<TABLE bordercolor="black" BORDER="1"  width="100%" >
							<th ALIGN="CENTER" ><font color="blue">Financial Year</font></th>
							<xsl:for-each select="DATABASES/DATABASE">
								<script> RecordCount = RecordCount + 1; 
								
								</script>	
											
								<tr >
										<xsl:attribute name="id"><xsl:value-of select="@YEAR"/></xsl:attribute>
										<xsl:attribute name="style">cursor:hand </xsl:attribute>									
										<xsl:attribute name="onclick">
										    setReturnYearValue("<xsl:value-of select="@YEAR"/>");
											if(lastRowSelected1 != null)
											lastRowSelected1.bgColor="white";											
											this.bgColor="buttonface";
											this.foreColor="";
											lastRowSelected1 = this;
										</xsl:attribute>
										
										
										<TD align='left'><xsl:value-of select="@YEAR"/> </TD>
											
												
								</tr>
							</xsl:for-each>
						</TABLE>
					</TD>
					<TD valign="TOP">					
					</TD>
					<TD valign="TOP">		
								
						<TABLE bordercolor="black" BORDER="1"  width="100%" >
							<th ALIGN="CENTER"  >
							<font color="blue">
							NSDL DP Id
							</font>
							</th>
							<xsl:for-each select="DATABASES/DATABASE[@YEAR='Current']/NSDLDB/NSDLDP">	
								<script> RecordCount = RecordCount + 1; </script>						
								<tr align="left">
										<xsl:attribute name="id"><xsl:value-of select="@DPID"/></xsl:attribute>
										<xsl:attribute name="style">cursor:hand </xsl:attribute>									
										<xsl:attribute name="onclick">
											setReturnNsdlDpValue("<xsl:value-of select="@DPID"/>");
											if(lastRowSelected2 != null)
											lastRowSelected2.bgColor="white";											
											this.bgColor="buttonface";
											this.foreColor="";
											lastRowSelected2 = this;
										</xsl:attribute>
										
										<TD align="left">
										
												<xsl:value-of select="@DPID"/>	
										</TD>												
								</tr>
							</xsl:for-each>
						</TABLE>					
					</TD>
					<TD valign="TOP">					
					</TD>
					<TD valign="TOP">					
						<TABLE BORDER="1"  bordercolor="black" width="100%" >
							<th ALIGN="CENTER">
							<font color="blue">
							CDSL DP Id
							</font>
							</th>
							<xsl:for-each select="DATABASES/DATABASE[@YEAR='Current']/CDSLDB/CDSLDP">	
								<script> RecordCount = RecordCount + 1; </script>						
								<tr align="left">
										<xsl:attribute name="id"><xsl:value-of select="@DPID"/></xsl:attribute>
										<xsl:attribute name="style">cursor:hand </xsl:attribute>									
										<xsl:attribute name="onclick">
											setReturnCdslDpValue("<xsl:value-of select="@DPID"/>")
											if(lastRowSelected3 != null)
											lastRowSelected3.bgColor="white";											
											this.bgColor="buttonface";
											this.foreColor="";
											lastRowSelected3 = this;
										</xsl:attribute>
										<TD align="left">
												<xsl:value-of select="@DPID"/>	
										</TD>												
								</tr>
							</xsl:for-each>
						</TABLE>
						
					</TD>
				</TR>
				
			</TABLE>
		</FONT>
		
	</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
  
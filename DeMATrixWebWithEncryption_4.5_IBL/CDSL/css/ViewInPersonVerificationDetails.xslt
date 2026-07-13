<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<HTML> 
<script type="text/javascript">

var lastRowSelected = null; 

function setReturnValue(AcctId,HolderIndicator,PAN)
{	
	ViewIPVImage(AcctId,HolderIndicator,PAN);	
}	
function window_onunload()
{
    window.returnValue = null;	
    return true;    
}
</script>
<BODY onunload="return window_onunload();">
<font size="1">
<TABLE id="tblIPVDetails" BORDER="1" WIDTH="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<tr>
	<td width="7%">Acct Id</td>
	<td width="8%">Client Id</td>
	<td width="10%">Holder Type</td>
	<td width="17%">Holder Name</td>
	<td width="10%">PAN</td>
	<td width="8%">IPV Type</td>
	<td width="10%">IPV Performed</td>
	<td width="10%">Entry By/On</td>
</tr>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table">
	<TR class="XMLgridRow" name="trIPVDetails">
			<xsl:attribute name="style">cursor:hand</xsl:attribute>					
			<xsl:attribute name="onclick">
				setReturnValue('<xsl:value-of select="ACCT_ID" />','<xsl:value-of select="HOLDER_INDICATOR" />','<xsl:value-of select="PAN" />');
				if(lastRowSelected != null)
					lastRowSelected.className="XMLgridRow" ;
				this.className="XMLgridRow_selected";
				lastRowSelected = this;
			</xsl:attribute>
			<xsl:attribute name="ondblclick">				
				setReturnValue('<xsl:value-of select="ACCT_ID" />','<xsl:value-of select="HOLDER_INDICATOR" />','<xsl:value-of select="PAN" />');
				if(lastRowSelected != null)
					lastRowSelected.className="XMLgridRow" ;
				this.className="XMLgridRow_selected";
				lastRowSelected = this;				
			</xsl:attribute>
			<font size="2">
			<TD><xsl:value-of select="ACCT_ID"/>  </TD>
			<TD><xsl:value-of select="CLIENT_ID"/>  </TD>
			<TD>				
				<xsl:choose>
					<xsl:when test="HOLDER_INDICATOR[. = '1']">
						1st Holder
					</xsl:when>
					<xsl:when test="HOLDER_INDICATOR[. = '2']">
						2nd Holder
					</xsl:when>		
					<xsl:when test="HOLDER_INDICATOR[. = '3']">
						3rd Holder
					</xsl:when>		
				</xsl:choose>
			</TD>			
			<TD><xsl:value-of select="HOLDER_NAME"/> </TD>
			<TD><xsl:value-of select="PAN"/> </TD>
			<TD>	
				<xsl:choose>
					<xsl:when test="IPV_TYPE[. = 'A']">
						Actual
					</xsl:when>
					<xsl:when test="IPV_TYPE[. = 'W']">
						Web-cam
					</xsl:when>		
				</xsl:choose>	
			</TD>
			<TD align ="center">	
				<xsl:choose>
					<xsl:when test="IPV_PERFORMED[. = 'N']">
						No
					</xsl:when>
					<xsl:when test="IPV_PERFORMED[. = 'Y']">
						Yes
					</xsl:when>		
				</xsl:choose>	
			</TD>		
			<TD>
				<xsl:choose>
					<xsl:when test="ENTRY_BY[. != '']">
						By:<xsl:value-of select="ENTRY_BY"/>
					</xsl:when>													
				</xsl:choose>
				<xsl:choose>
					<xsl:when test="ENTRY_ON[. != '']">
						On:<xsl:value-of select="ENTRY_ON"/>
					</xsl:when>
				</xsl:choose>
			</TD>		
			</font>
	</TR>
</xsl:for-each>
<TR>
<TD colspan="5" align="center">
 </TD>
</TR>
</TBODY>
</TABLE>
</font>
</BODY>
</HTML>
</xsl:template>
</xsl:stylesheet>
  
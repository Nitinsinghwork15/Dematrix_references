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
					
function setReturnValue
(	
	CLIENT_ID,HOLDER_INDICATOR,BO_STATUS,ENTRY_BY,ENTRY_ON
)
{

}
					


</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>Mapping<br/>ID</TH>
	<TH>Client ID</TH>   
	<TH>Holder Indicator/<br/> Name</TH>   
	<TH>POA ID/<br/>Name</TH>  
	<TH>POA Type</TH>  
	<TH>Activation DATE/<br/>DeActivation Date</TH>
	<TH>Mapping Status</TH>
	<TH>Status</TH>
	<TH>Audit Trail</TH>
	
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/POADetails">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="CLIENT_ID"/>',
'<xsl:value-of select="HOLDER_INDICATOR"/>',
'<xsl:value-of select="BO_STATUS"/>',
'<xsl:value-of select="ENTRY_BY"/>',
'<xsl:value-of select="ENTRY_ON"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
	<TD><xsl:value-of select="MAPPING_ID"/></TD>
	<TD><xsl:value-of select="CLIENT_ID"/></TD>
	<TD><xsl:value-of select="HOLDER_INDICATOR"/> <br/> <xsl:value-of select="HOLDER_NAME"/></TD>
	<TD><xsl:value-of select="POA_ID"/><br/> <xsl:value-of select="POA_NAME"/></TD>
	<td><xsl:value-of select="POA_TYPE"/></td>
	<TD><xsl:value-of select="POA_CREATION_DATE"/><br/> <xsl:value-of select="POA_DEACTIVATION_DATE"/></TD>
	<td><xsl:value-of select="MAPPING_STATUS"/></td>
	<td><xsl:value-of select="STATUS"/></td>
	
			<TD name="EntryBy" >
				<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0" width="100%">
					<TR>
						<td>Entry  :<xsl:value-of select="ENTRY_BY" /> <xsl:value-of select="ENTRY_ON" /></td>
					</TR>	
					<TR>
						<td>Autho :<xsl:value-of select="AUTH_BY"/> <xsl:value-of select="AUTH_ON"/></td>
					</TR>
				</TABLE>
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

  
  
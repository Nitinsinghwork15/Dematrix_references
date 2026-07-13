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
var EntryBy="";
var BoStatus="";
var CurrUserId="";

function setReturnValue(FROM_DATE,TO_DATE)
{	
	document.all("txtFromDate").value = FROM_DATE;
	document.all("txtToDate").value = TO_DATE;
}
function chkrls(ENTRY_BY,ChkBox,Status)
{
	CurrUserId = document.all("hdnUserId").value;
	EntryBy=ENTRY_BY;
	BoStatus=Status;
	
	/*if(ENTRY_BY.toUpperCase()==CurrUserId.toUpperCase())
	{	
		ChkBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
	}*/
}
					
</script>
<BODY>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD BGCOLOR="SILVER">
	<TH>PROCESS ID</TH> 
	<TH>FROM DATE</TH> 
	<TH>TO DATE</TH> 
	<TH>STATUS</TH>   
	<TH>ENTRY BY</TH>   
	<TH>ENTRY ON</TH>   
	<TH>AUTH BY</TH>   
	<TH>AUTH ON</TH> 
	<TH>SELECT</TH>  
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/RevenueDetails">
<script> RecordCount = RecordCount + 1; </script>
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue(
'<xsl:value-of select="FROM_DATE"/>',
'<xsl:value-of select="TO_DATE"/>'
);
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>	
<font size="2">

	<TD><xsl:value-of select="PROCESS_ID"/> </TD>
	<TD><xsl:value-of select="FROM_DATE"/> </TD>
	<TD><xsl:value-of select="TO_DATE"/> </TD>
	<TD><xsl:value-of select="STATUS_DESC"/></TD>
	<TD><xsl:value-of select="ENTRY_BY"/></TD>
	<TD><xsl:value-of select="ENTRY_ON"/></TD>
	<TD><xsl:value-of select="AUTHORISED_BY"/></TD>
	<TD><xsl:value-of select="AUTHORISED_ON"/></TD>
	<td>
		<xsl:if test="(BO_STATUS[. = 1001])" >
		<input type="checkBox" >
		<xsl:attribute name="id">chkStatus</xsl:attribute>
		<xsl:attribute name="name">chkStatus</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="PROCESS_ID" /></xsl:attribute>
		<xsl:attribute name="onclick">chkrls('<xsl:value-of select="ENTRY_BY" />',this,'<xsl:value-of select="BO_STATUS" />');</xsl:attribute>
		</input>
		</xsl:if>
		
		<xsl:if test="(BO_STATUS[. = 1002])" >
		<input type="checkBox" >
		<xsl:attribute name="id">chkStatus</xsl:attribute>
		<xsl:attribute name="name">chkStatus</xsl:attribute>
		<xsl:attribute name="value"><xsl:value-of select="PROCESS_ID" /></xsl:attribute>
		<xsl:attribute name="onclick">chkrls('<xsl:value-of select="ENTRY_BY" />',this,'<xsl:value-of select="BO_STATUS" />');</xsl:attribute>
		</input>
		</xsl:if>
		
	</td>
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

  
  
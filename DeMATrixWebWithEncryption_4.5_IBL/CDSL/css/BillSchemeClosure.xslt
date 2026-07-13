<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RlsCount = 0 ;
var RecordCount =0;
var lastRowSelected = null;
var CurrUserId = ""; 
function setReturnValue(BILL_SCHEME_CODE,SCHEME_DESC,START_DATE,END_DATE,SCHEME_TYPE,ENTRY_BY,ENTRY_ON,status)
{
	
	if (status==1002)
	{
		document.all("txtSchemeCode").value=BILL_SCHEME_CODE;
		document.all("txtScheme").value=SCHEME_DESC.trim();
		document.all("txtFromDate").value=START_DATE.trim();

		if(END_DATE.trim()!="")
		{
			document.all("txtToDate").value=END_DATE;
		}
		else
		{
			document.all("txtToDate").value="dd/mm/yyyy";
		}
			
		document.all("cmdClosure").disabled=false;
		document.all("cmdConfirmClosure").disabled="disabled";
	}
	else
	{
		document.all("cmdClosure").disabled="disabled";
	}
}
function chkrls(flag,ENTRY_BY,ChkBox,status)
{
	CurrUserId = document.all("hdnCurrentUserId").value.trim();
	if(ENTRY_BY.trim()==CurrUserId)
	{	
		ChkBox.checked=false;
		alert('Maker Checker Can Not Be Same'); 
	}
	else
	{
			if(flag==true)
			{
				RlsCount = RlsCount + 1;
			}
			else
			{
				RlsCount = RlsCount - 1;
			}
			if(RlsCount == 0)
			{
				document.all("cmdConfirmClosure").disabled="disabled";
			}
			else
			{
				document.all("cmdConfirmClosure").disabled=false;
				document.all("cmdClosure").disabled="disabled";
			}
	}

}

</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>SCHEME CODE </TH>
<TH>SCHEME </TH>
<TH>START DATE</TH>
<TH>END DATE</TH>
<TH>SCHEME TYPE</TH>
<TH>ENTRY BY</TH>
<TH>ENTRY ON</TH>
<TH>SCHEME CHANGE</TH>
<TH>Status</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BILL_SCHEMES">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="BILL_SCHEME_CODE" />',
' <xsl:value-of select="SCHEME_DESC" />',
' <xsl:value-of select="START_DATE" />',
'<xsl:value-of select="END_DATE" /> ',
' <xsl:value-of select="SCHEME_TYPE" />',
' <xsl:value-of select="ENTRY_BY" />',
' <xsl:value-of select="ENTRY_ON" />','<xsl:value-of select="BO_STATUS" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="BILL_SCHEME_CODE" /> </TD>
<TD> <xsl:value-of select="SCHEME_DESC" /> </TD>
<TD> <xsl:value-of select="START_DATE" /> </TD>
<TD> <xsl:value-of select="END_DATE" /> </TD>
<TD> <xsl:value-of select="SCHEME_TYPE" /> </TD>
<TD> <xsl:value-of select="ENTRY_BY" /> </TD>
<TD> <xsl:value-of select="ENTRY_ON" /> </TD>
<!--TD> <xsl:value-of select="BO_STATUS" /> </TD-->
<TD>
<xsl:choose>
<xsl:when test="SCHEME_CHANGE[. = 'M']">
Manual
</xsl:when>
<xsl:otherwise>
Auto
</xsl:otherwise>
</xsl:choose>
</TD>
<TD>
<xsl:choose>
<xsl:when test="BO_STATUS[. = '1002']">
Released
</xsl:when>
<xsl:when test="BO_STATUS[. = '1005']">
	<INPUT TYPE="checkbox" ID="chkSchemeClosureConfirm" Name="chkSchemeClosure" >
	<xsl:attribute name="VALUE"><xsl:value-of select="BILL_SCHEME_CODE" />
	</xsl:attribute>
	<xsl:attribute name="onclick">chkrls(this.checked,'<xsl:value-of select="ENTRY_BY" />',this,'<xsl:value-of select="BO_STATUS" />');
	</xsl:attribute>
	</INPUT>
</xsl:when>
<xsl:when test="BO_STATUS[. = '1003']">
Closed
</xsl:when>
<xsl:otherwise>
unknown
</xsl:otherwise>
</xsl:choose>
</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
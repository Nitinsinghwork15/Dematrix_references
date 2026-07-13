<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var lastRowSelected = null; 
var RlsCount=0;

function setReturnValue(BillSchemeCode,SchemeName,StartDate,EndDate, BoStatus)
{

	document.all("txtBillSchemeCode").value = BillSchemeCode;
	document.all("txtBillSchemeName").value = SchemeName;
	document.all("txtStartDate").value = StartDate;
	document.all("txtEndDate").value = EndDate;
	document.all("hdnSchemeCode").value=BillSchemeCode;
	if(BoStatus == 1001 || BoStatus == 1002)
	{
		document.all("cmdModify").disabled=false;
		document.all("cmdDelete").disabled=false;
	}
	else
	{
		document.all("cmdDelete").disabled="disabled";
		document.all("cmdModify").disabled="disabled";
		
	}	
	
}
	
function chkrls(flag,BoStatus)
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
			document.all("cmdDelete").disabled="disabled";
			document.all("cmdModify").disabled="disabled";
			if(BoStatus == 1001 )
			{
				document.all("cmdModify").disabled=false;
			}
			else
			{
				document.all("cmdModify").disabled="disabled";
			}	
			
		}
		else
		{
			document.all("cmdDelete").disabled=false;
			document.all("cmdModify").disabled=false;
			//document.all("cmdModify").disabled="disabled";
		}	
		
		
}
</script>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<th>ID</th>
<TH>SCHEME CODE </TH>
<TH>SCHEME </TH>
<TH>START DATE</TH>
<TH>END DATE</TH>
<TH>SCHEME TYPE</TH>
<TH>SCHEME CHANGE</TH>
<TH>SELECT</TH>
<!--
<TH>
 <INPUT  type="checkbox" >
 <xsl:attribute name="id">chkSelectAll</xsl:attribute>
<xsl:attribute name="name">chkSelectAll</xsl:attribute>
<xsl:attribute name="value">ALL</xsl:attribute>
<xsl:attribute name="onclick">SelectAll(this.checked)</xsl:attribute>
 </INPUT>
</TH>
-->
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/BILL_SCHEMES">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="BILL_SCHEME_CODE" />','<xsl:value-of select="SCHEME_DESC" />','<xsl:value-of select="START_DATE" />','<xsl:value-of select="END_DATE" />','<xsl:value-of select="BO_STATUS" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID" /></TD>
<TD><xsl:value-of select="BILL_SCHEME_CODE" /> </TD>
<TD> <xsl:value-of select="SCHEME_DESC" /> </TD>
<TD> <xsl:value-of select="START_DATE" /> </TD>
<TD> <xsl:value-of select="END_DATE" /> </TD>
<TD> <xsl:value-of select="SCHEME_TYPE" /> </TD>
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
 <xsl:when test="BO_STATUS[. = 1001]">
<INPUT TYPE="checkbox" ID="chkDelete" Name="chkrlsDelete" >
<xsl:attribute name="id">chkDelete</xsl:attribute>
<xsl:attribute name="name">chkDelete</xsl:attribute>
<xsl:attribute name="VALUE"><xsl:value-of select="BILL_SCHEME_CODE" />
</xsl:attribute>
<xsl:attribute name="onclick">chkrls(this.checked,'<xsl:value-of select="BO_STATUS" />');
</xsl:attribute>
</INPUT>
</xsl:when>
 <xsl:when test="BO_STATUS[. = 1002]" >
	<INPUT TYPE="checkbox" ID="chkrlsDelete" Name="chkrlsDelete" >
	<xsl:attribute name="VALUE"><xsl:value-of select="BILL_SCHEME_CODE" />
	</xsl:attribute>
	<xsl:attribute name="onclick">chkrls(this.checked,'<xsl:value-of select="BO_STATUS" />');
	</xsl:attribute>
	</INPUT>
</xsl:when>
<xsl:when test="BO_STATUS[. = 9999]">
	Released
</xsl:when>
<xsl:when test="BO_STATUS[. = 1003]">
	Closed
</xsl:when>
<xsl:otherwise>
	<xsl:value-of select="BO_STATUS"/>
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

  
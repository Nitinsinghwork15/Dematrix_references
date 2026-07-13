<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(StartDate, EndDate, Status, StatusDesc)
{
		document.getElementById("lblMessage").innerText="";
		
		document.all("cmdNew").style.display="inline";
		document.all("cmdSave").style.display="none";
		
		document.all("txtStartDate").value = StartDate;
		document.all("txtEndDate").value = EndDate;
		document.all("txtStatus").value = StatusDesc;
		if(Status=='C')
		{
			document.all("cmdUpdate").style.display="inline";
			document.all("txtEndDate").readOnly=false;
		}
		else
			document.all("cmdUpdate").style.display="none";

		if(Status=='P')
		{
			document.all("cmdClose").style.display="inline";
			document.all("txtEndDate").readOnly=true;
		}
		else
			document.all("cmdClose").style.display="none";

		if(Status=='B' || Status=='I')
		{
			document.all("cmdLock").style.display="inline";
			document.all("txtEndDate").readOnly=true;
		}
		else
			document.all("cmdLock").style.display="none";

		if(Status=='L')
		{
			document.all("cmdUnLock").style.display="inline";
			document.all("txtEndDate").readOnly=true;
		}
		else
			document.all("cmdUnLock").style.display="none";
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH> START DATE </TH>
<TH> END DATE </TH>
<TH> STATUS </TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/FINANCIAL_YEAR_DETAIL">
<TR class="XMLgridRow" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="FROM_DATE" />','<xsl:value-of select="TO_DATE" />','<xsl:value-of select="STATUS" />','<xsl:value-of select="STATUS_DESC" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="FROM_DATE"/> </TD>
<TD><xsl:value-of select="TO_DATE"/> </TD>
<TD><xsl:value-of select="STATUS_DESC"/> </TD>
</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
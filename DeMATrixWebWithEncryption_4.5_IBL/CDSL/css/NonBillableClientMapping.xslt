<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
 xmlns:ms="urn:schemas-microsoft-com:xslt" version="1.0">
<xsl:template match="/">
<HEAD>
<SCRIPT>
var RecordCount =0;
//var retVal = new Object();
var lastRowSelected = null; 
</SCRIPT>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">

<TH>CLIENT ID</TH>
<TH>CLIENT NAME</TH>
<TH>BRANCH CODE</TH>
<TH>MODIFICATION TYPE</TH>
<TH>MODIFICATION DATE</TH>
<TH>MARK AS NON BILLABLE</TH>
<TH align="center"><INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" />  </TH>
</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/NonBillableClientMapping">
<script> RecordCount = RecordCount + 1;
//alert(RecordCount);
 </script>
<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>

<font size="2">
<TD><xsl:value-of select="CLIENT_ID"/></TD>
<TD><xsl:value-of select="CLIENT_NAME"/> </TD>
<TD><xsl:value-of select="BRANCH_CODE"/> </TD>
<TD><xsl:value-of select="MODIFIED_FOR"/> </TD>
<TD><xsl:value-of select="MODIFICATION_DATE"/> <br/><xsl:value-of select="DueDate"/> </TD>
<TD>
	
	<xsl:choose>
	<xsl:when test="IS_BILLABLE[. = 'N']"  >
		Marked Non Billable by: <xsl:value-of select="NONBILLABLE_MARKED_BY"/> on: <xsl:value-of select="NONBILLABLE_MARKED_ON"/>
	</xsl:when>
	<xsl:otherwise>
	</xsl:otherwise>
	</xsl:choose>
</TD>

<TD align="center">
	<xsl:choose>
	<xsl:when test="IS_BILLABLE[. = 'N']"  >
				<INPUT TYPE="checkbox"  Name="chkModNo" >
				<xsl:attribute name="VALUE"><xsl:value-of select="MODIFICATION_ID" /></xsl:attribute>
				<xsl:attribute name="CHECKED">true</xsl:attribute>
				<xsl:attribute name="onclick">chkModNo_onclick(this);</xsl:attribute>
				</INPUT>
	</xsl:when>
	<xsl:otherwise>
				<INPUT TYPE="checkbox"  Name="chkModNo" >
				<xsl:attribute name="VALUE"><xsl:value-of select="MODIFICATION_ID" /></xsl:attribute>
				<xsl:attribute name="onclick">chkModNo_onclick(this);</xsl:attribute>
				</INPUT>
	</xsl:otherwise>
	</xsl:choose>
				<INPUT TYPE="checkbox"  Name="chkNonBillable" >
				<xsl:attribute name="style">display:none</xsl:attribute>
				<xsl:attribute name="ID">chkMod<xsl:value-of select="MODIFICATION_ID" /></xsl:attribute>
				<xsl:attribute name="VALUE"><xsl:value-of select="MODIFICATION_ID" />~<xsl:value-of select="IS_BILLABLE" /></xsl:attribute>
				<xsl:attribute name="Title"><xsl:value-of select="MODIFICATION_ID" />~<xsl:value-of select="IS_BILLABLE" /></xsl:attribute>
				<xsl:attribute name="CHECKED">true</xsl:attribute>
				</INPUT>
	</TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
<span id="ResultSpan" style="display:none" class="labelerror">No Records found</span>
<script>
if(RecordCount == 0)
{
	document.all("ResultSpan").style.display="inline";
}
</script>
</font>
</xsl:template>
</xsl:stylesheet>
  
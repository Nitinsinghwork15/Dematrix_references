<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(ID,ISIN,Reference,Summary,Desc,WarningError,DisplayOnDemat
,DisplayOnRemat,DisplayOnPledge,DisplayOnInstPunch,EffectiveFrom,EffectiveTo,EntryBy,EntryOn,AuthBy,AuthOn,CanceledBy,CanceledOn,Status)
{	
	
	document.all("HdnID").value=ID;
	document.all("txtISINNo").value=ISIN;
	document.all("txtISINNo").readOnly=true;
	document.all("txtReference").value=Reference;
	document.all("txtSummary").value=Summary;
	document.all("txtDescription").value=Desc;
	document.all("cmdUpdate").disabled=true;
	if(WarningError=="W")
	{
		document.all("OptWarning").checked=true;
	}
	else
	{
		document.all("OptError").checked=true;
	}
	if(DisplayOnDemat=="Y")
	{
		document.all("chkDemat").checked=true;
	}
	else
	{
		document.all("chkDemat").checked=false;
	}
	if(DisplayOnRemat=="Y")
	{
		document.all("chkRemat").checked=true;
	}
	else
	{
		document.all("chkRemat").checked=false;
	}
	if(DisplayOnPledge=="Y")
	{
		document.all("chkPledge").checked=true;
	}
	else
	{
		document.all("chkPledge").checked=false;
	}
	if(DisplayOnInstPunch=="Y")
	{
		document.all("chkInstPunching").checked=true;
	}
	else
	{
		document.all("chkInstPunching").checked=false;
	}
	if(EffectiveFrom != "")
	{
		document.all("txtFromDate").value=EffectiveFrom;
	}
	else
	{
		document.all("txtFromDate").value ="dd/mm/yyyy";
	}
	if(EffectiveTo != "")
	{
		document.all("txtToDate").value=EffectiveTo;
	}
	else
	{
		document.all("txtToDate").value ="dd/mm/yyyy";
	}
	document.all("txtEntryBy").value=EntryBy;
	document.all("txtEntryOn").value=EntryOn;
	document.all("txtAuthBy").value=AuthBy;
	document.all("txtAuthOn").value=AuthOn;
	if(Status == '1003')
	{
	document.all("txtCanceledBy").value=CanceledBy;
	document.all("txtCancelledOn").value=CanceledOn;
	}
	else
	{
	document.all("txtCanceledBy").value="";
	document.all("txtCancelledOn").value="";
	}
	if(Status == '1002')
	{
		document.all("cmdUpdate").disabled=false;
		document.all("cmdCancel").disabled=false;
		document.all("cmdRelease").disabled=false;
		document.all("cmdSave").disabled=true;
	}
	
	if(Status == '1003')
	{
		document.all("cmdUpdate").disabled=false;
		document.all("cmdCancel").disabled=false;
		document.all("cmdRelease").disabled=false;
		document.all("cmdSave").disabled=true;
	}
	
	if(Status == '1001')
	{
		document.all("cmdUpdate").disabled=false;
		document.all("cmdCancel").disabled=false;
		document.all("cmdRelease").disabled=false;
		document.all("cmdSave").disabled=true;
	}
	 
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH>ID </TH>
<TH>ISIN</TH>
<TH>REFERENCE</TH>
<TH>SUMMARY</TH>
<TH>STATUS</TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/ISIN_DETAILS">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">

setReturnValue('<xsl:value-of select="ID" />','<xsl:value-of select="ISIN" />',
			   '<xsl:value-of select="REFERENCE" />','<xsl:value-of select="SUMMARY" />',
			   '<xsl:value-of select="DESCRIPTION" />','<xsl:value-of select="WARNING_ERROR" />',
			   '<xsl:value-of select="DISPLAY_ON_DEMAT" />','<xsl:value-of select="DISPLAY_ON_REMAT" />',
			   '<xsl:value-of select="DISPLAY_ON_PLEDGE" />','<xsl:value-of select="DISPLAY_ON_INSTPUNCH" />',
			   '<xsl:value-of select="EFFECTIVE_FROM" />','<xsl:value-of select="EFFECTIVE_TO" />',
			    '<xsl:value-of select="ENTRY_BY" />',
			   '<xsl:value-of select="ENTRY_ON" />','<xsl:value-of select="AUTHORIZED_BY" />',
			   '<xsl:value-of select="AUTHORIZED_ON" />','<xsl:value-of select="LAST_MODIFIED_BY" />', 
			   '<xsl:value-of select="LAST_MODIFIED_ON" />',<xsl:value-of select="STATUS"/>);

if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="ID"/> </TD>
<TD><xsl:value-of select="ISIN"/> </TD>
<TD><xsl:value-of select="REFERENCE"/> </TD>
<TD><xsl:value-of select="SUMMARY"/> </TD>
<TD>
<!-- <xsl:if test="(not(<xsl:value-of select="ENTRY_BY"/> = document.all("txtName").value))" > -->
<xsl:if test="(STATUS[. = 1001])" >
	<input type="checkBox" >
	<xsl:attribute name="id">chkStatus</xsl:attribute>
	<xsl:attribute name="name">chkStatus</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="ID" /></xsl:attribute>
	</input>
</xsl:if>

<xsl:if test="(STATUS[. = 1002])" >
	Released
</xsl:if>

<xsl:if test="(STATUS[. = 1003])" >
	Cancelled
</xsl:if>

</TD>


</TR>
</xsl:for-each>
<TR>
</TR>
</TBODY>
</TABLE>
</font>
</xsl:template>
</xsl:stylesheet>

  
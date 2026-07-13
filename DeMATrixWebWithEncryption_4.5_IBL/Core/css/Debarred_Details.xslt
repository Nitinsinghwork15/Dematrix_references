<?xml version="1.0" encoding="UTF-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<HEAD>
<script>
var retVal = new Object();
var lastRowSelected = null; 

function setReturnValue(Type,PanOrName,Remarks,EntryBy,EntryOn,AuthBy,AuthOn,CanceledBy,CanceledOn,Status)
{	
	if(Type == 'P')
	{	
		document.all("OptDebarrtedPAN").checked = true;
		document.all("OptNAME").checked = false;
		document.all("trPAN").style.display="inline";
		document.all("trNAME").style.display="none";
		document.all("txtPAN").value=PanOrName;
	}
	else
	{
		document.all("OptNAME").checked = true;
		document.all("OptDebarrtedPAN").checked = false;
		document.all("trPAN").style.display="none";
		document.all("trNAME").style.display="inline";
		document.all("txtName").value=PanOrName;
	}
	document.all("txtRemarks").value=Remarks;
	document.all("txtEntryBy").value=EntryBy;
	document.all("txtEntryOn").value=EntryOn;
	document.all("txtAuthBy").value=AuthBy;
	document.all("txtAuthOn").value=AuthOn;
	document.all("txtCanceledBy").value=CanceledBy;
	document.all("txtCancelledOn").value=CanceledOn;
	if(Status == '1002')
	{
		
		document.all("cmdSave").disabled=true;
		document.all("cmdUpdate").disabled=true;
		document.all("cmdCancel").disabled=true;
		document.all("cmdRelease").disabled=true;
	}
	
	if(Status == '1003')
	{
		document.all("cmdSave").disabled=false;
		document.all("cmdUpdate").disabled=true;
		document.all("cmdCancel").disabled=true;
		document.all("cmdRelease").disabled=true;
	}
	
	if(Status == '1001')
	{
		document.all("cmdSave").disabled=false;
		document.all("cmdUpdate").disabled=false;
		document.all("cmdCancel").disabled=false;
		document.all("cmdRelease").disabled=false;
	}
}

</script>
</HEAD>
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TR>
<TH>TYPE </TH>
<TH>PAN/NAME</TH>
<TH>REMARKS</TH>
<TH>STATUS</TH>
<TH>RELEASE</TH>
</TR>

</THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/DEBARRTED_DETAILS">
<TR bgcolor="#aabbcc" valign="top">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="DEBAR_TYPE" />','<xsl:value-of select="PAN_NAME" />',
			   '<xsl:value-of select="REMARKS" />','<xsl:value-of select="ENTRY_BY" />',
			   '<xsl:value-of select="ENTRY_ON" />','<xsl:value-of select="AUTHORISED_BY" />',
			   '<xsl:value-of select="AUTHORISED_ON" />','<xsl:value-of select="CANCELLED_BY" />', 
			   '<xsl:value-of select="CANCELLED_ON" />',<xsl:value-of select="STATUS"/>);
if(lastRowSelected != null)
	lastRowSelected.bgColor="#aabbcc";
this.bgColor="ButtonFace";
lastRowSelected = this;
</xsl:attribute>

<TD><xsl:value-of select="DEBAR_TYPE"/> </TD>
<TD><xsl:value-of select="PAN_NAME"/> </TD>
<TD><xsl:value-of select="REMARKS"/> </TD>
<TD><xsl:value-of select="STATUS"/> </TD>
<TD>
<!-- <xsl:if test="(not(<xsl:value-of select="ENTRY_BY"/> = document.all("txtName").value))" > -->
<xsl:if test="(STATUS[. = 1001])" >
	<input type="checkBox" >
	<xsl:attribute name="id">chkStatus</xsl:attribute>
	<xsl:attribute name="name">chkStatus</xsl:attribute>
	<xsl:attribute name="value"><xsl:value-of select="PAN_NAME" /></xsl:attribute>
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

  
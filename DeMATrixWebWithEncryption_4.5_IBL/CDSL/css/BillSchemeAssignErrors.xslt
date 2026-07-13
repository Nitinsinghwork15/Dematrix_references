<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var SuccessCount = 0;
var lastRowSelected = null; 
function fnTabClick(TabNo)
		{
			document.all("Td1").className="clsTab";
			document.all("Td2").className="clsTab";
			document.all("rowNavigateSuccess").style.display="none";
			document.all("rowNavigateErrors").style.display="none";
			document.all("txtTabNo").value = TabNo;
			if(TabNo == 1)
			{
			document.all("rowErrors").style.display="inline";
			document.all("rowSuccess").style.display="none";
			document.all("rowNavigateErrors").style.display="inline";			
			document.all("Td1").className="clsTabSelected";
			}
			if(TabNo == 2)
			{
			document.all("rowNavigateSuccess").style.display="inline";
			document.all("rowErrors").style.display="none";
			document.all("rowSuccess").style.display="inline";
			document.all("Td2").className="clsTabSelected";
			}
		}
</script>
<table width="100%" border="0">
<tr>
<td id="Td1" width="20%" onclick="fnTabClick(1)" style="CURSOR: hand" class="clsTab"><b>Errors</b></td>
<td id="Td2" width="20%" onclick="fnTabClick(2)" style="CURSOR: hand" class="clsTab"><b>Confirmation</b></td>
<td width="60%" class="clsTab"></td>
</tr>
<tr id="rowErrors"><td colspan="3">
<font size="1">
<table width="100%">
<tr bgcolor="darkgray"><td>
<font size="2">
Scheme can not be assigned to following clients due to the reasons stated
</font>
</td></tr>
</table>
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH>ID</TH>
<TH>CLIENT ID </TH>
<TH>REASON</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID" /> </TD>
<TD><xsl:value-of select="CLIENT_ID" /> </TD>
<TD> <xsl:value-of select="DESCR" /> </TD>
</font>
</TR>
</xsl:for-each>
</TBODY>
</TABLE>
</font>
</td></tr>
<tr id="rowSuccess" style="display:none"><td colspan="3">
<font size="1">
<table width="100%">
<tr bgcolor="darkgray"><td>
<font size="2">
<span id="SpnSuccessMsg">Scheme can be assigned to following clients</span>
</font>
</td></tr>
</table>
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">
<TH> ID </TH>
<TH>CLIENT ID </TH>
<TH>CLIENT NAME</TH>
 </THEAD>
<TBODY>
<xsl:for-each select="NewDataSet/Table1">
<TR class="XMLgridRow">
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="ID" /> </TD>
<TD><xsl:value-of select="CLIENT_ID" /> </TD>
<TD><xsl:value-of select="FIRST_HOLDER_NAME" /> </TD>
</font>
</TR>
<script>SuccessCount = SuccessCount + 1;</script>
</xsl:for-each>
</TBODY>
<script>
		document.all("hdnSuccessCnt").value = SuccessCount;
		if(SuccessCount==0)
		{
		document.all("SpnSuccessMsg").innerText = "No records available for confirmation";
		}
</script>
</TABLE>
</font>
</td></tr>
</table>
<script>
var TabNo = document.all("txtTabNo").value;
fnTabClick(TabNo * 1);</script>
</xsl:template>
</xsl:stylesheet>

  
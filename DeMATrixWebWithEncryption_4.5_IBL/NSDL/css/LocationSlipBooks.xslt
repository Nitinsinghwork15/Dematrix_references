<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<!--<HTML> -->


<script>

var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var RlsCount = 0 ;
function setReturnValue(InventoryId,SlipNoFormat,FromSlipNo,ToSlipNo,NoOfBooks,Status)
{

	retVal.InventoryId = InventoryId ;
		
}
function chkrls(ctrl,flag,sMaker)
{
	if(document.all("hdnUserId").value == sMaker)
	{
		ShowMessage("Maker and Checker are same. \nUser can't authorize the entry made by himself.");
		ctrl.checked = false;
		return;
	}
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
	document.all("cmdRelease").disabled="disabled";
	}
	else
	{
	document.all("cmdRelease").disabled=false;
	}
}

</script>

<!--
<BODY onclick="return window_onclick();">
-->
<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">

<TH> INV<br/>ID </TH>
<TH>INSTRUCTION </TH>
<TH>SERIES</TH>
<TH> FROM<br/>SLIP NO </TH>
<TH> TO<br/>SLIP NO </TH>
<TH> NO OF<br/>BOOKS </TH>
<TH> LOCATION<br/>ID </TH>
<TH> ISSUED<br/>BY </TH>
<TH> Release <INPUT id="chkSelectAll" onclick="SelectAll();" type="checkbox" /></TH>
 </THEAD>
<TBODY>
 
<xsl:for-each select="NewDataSet/LOCATIONS_SLIP_BOOKS">

<script> RecordCount = RecordCount + 1; </script>

<TR class="XMLgridRow">
<xsl:attribute name="onmouseover">//this.bgColor="red";
</xsl:attribute>
<xsl:attribute name="onmouseout">//this.bgColor="#999900";
</xsl:attribute>
<xsl:attribute name="style">cursor:hand
</xsl:attribute>
<xsl:attribute name="onclick">
setReturnValue('<xsl:value-of select="INVENTORY_ID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
//this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
setReturnValue('<xsl:value-of select="INVENTORY_ID" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow";
//this.className="XMLgridRow_selected";
lastRowSelected = this;

</xsl:attribute>
<font size="2">
    


<TD><xsl:value-of select="INVENTORY_ID"/>  </TD>
<TD><xsl:value-of select="INST_DESC" /> </TD>
<TD><xsl:value-of select="SLIP_SERIES" /> </TD>
<TD> <xsl:value-of select="FROM_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="TO_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="NO_OF_BOOKS" /> </TD>
<TD><xsl:value-of select="LOCATION_ID"/> : <xsl:value-of select="LOCATION_NAME"/>   </TD>
<TD> <xsl:value-of select="ISSUED_BY" /> </TD>
<TD> 
 
<xsl:choose>
 <xsl:when test="STATUS[. != 2]">
<INPUT TYPE="checkbox" ID="chkRelease" Name="chkRelease" >
<xsl:attribute name="VALUE"><xsl:value-of select="INST_CODE" />#<xsl:value-of select="SLIP_SERIES" />#<xsl:value-of select="FROM_SLIP_NO" />#<xsl:value-of select="TO_SLIP_NO" /></xsl:attribute>
<xsl:attribute name="tag"> <xsl:value-of select="ISSUED_BY"/></xsl:attribute>
<xsl:attribute name="onclick">chkrls(this,this.checked,'<xsl:value-of select="ISSUED_BY" />');

</xsl:attribute>

</INPUT>

</xsl:when>
<xsl:otherwise>
	Released
</xsl:otherwise>
</xsl:choose>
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
document.all("ResultSpan").style.display="block";
}
</script>
</font>
<!--
</BODY>
</HTML>
-->
</xsl:template>
</xsl:stylesheet>

  
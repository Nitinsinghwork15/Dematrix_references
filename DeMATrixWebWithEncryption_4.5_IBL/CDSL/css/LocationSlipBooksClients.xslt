<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template match="/">
<script>
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
function setReturnValue(InventoryId,LocationId,BookSize,InstType,InstCode,LastModifiedOn,SlipSeries,FromSlipNo,ToSlipNo)
{
	retVal.InventoryId = InventoryId ;
	
	
	document.all("hdnInvId").value= InventoryId;
	document.all("hdnInstType").value = InstType;
	document.all("hdnInstCode").value= InstCode;
	document.all("hdnFromSlipNo").value = FromSlipNo;
	document.all("hdnToSlipNo").value = ToSlipNo;
	document.all("txtRangeSeries").value = SlipSeries;
	document.all("txtRangeFromNo").value = FromSlipNo;
	document.all("txtRangeToNo").value = ToSlipNo;
	document.all("hdnLastModifiedOn").value=LastModifiedOn;
	document.all("hdnLocationId").value= LocationId;	
	document.all("cmdClientIssueDtls").disabled=false;
}
function window_onclick() {
    if(lastRowSelected != null)
		window.returnValue = retVal;
	else window.returnValue = null;	
    return true;    
}
function Row_ondblclick()
{
	window_onclick();
}


</script>



<font size="1">
<TABLE BORDER="1" width="100%">
<THEAD ALIGN="CENTER" BGCOLOR="SILVER">

<TH>INV<br/>ID</TH>
<TH>INSTRUCTION </TH>
<TH>SERIES</TH>
<TH>FROM SLIP NO</TH>
<TH>TO SLIP NO</TH>
<TH>NO OF <br/> BOOKS</TH>
<TH>BOOKS<br/>ISSUED</TH>
<TH>LOCATION<br/>ID</TH>
<TH>ISSUED<br/>BY</TH>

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
setReturnValue('<xsl:value-of select="INVENTORY_ID" />','<xsl:value-of select="LOCATION_ID"/> ','<xsl:value-of select="BOOK_SIZE"/>','<xsl:value-of select="INST_DESC" />','<xsl:value-of select="INST_CODE" />','<xsl:value-of select="LAST_MODIFIED_ON" />','<xsl:value-of select="SLIP_SERIES" />','<xsl:value-of select="FROM_SLIP_NO" />','<xsl:value-of select="TO_SLIP_NO" />');
if(lastRowSelected != null)
	lastRowSelected.className="XMLgridRow" ;
this.className="XMLgridRow_selected";
lastRowSelected = this;
</xsl:attribute>
<xsl:attribute name="ondblclick">
document.all("hdnGetDetails").value = "TRUE";
document.forms[0].submit(); 
</xsl:attribute>
<font size="2">
<TD><xsl:value-of select="INVENTORY_ID"/>  </TD>
<TD><xsl:value-of select="INST_DESC" /> </TD>
<TD> <xsl:value-of select="SLIP_SERIES" /> </TD>
<TD> <xsl:value-of select="FROM_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="TO_SLIP_NO" /> </TD>
<TD> <xsl:value-of select="NO_OF_BOOKS" /> </TD>
<TD> <xsl:value-of select="NO_OF_BOOKS_ISSUED" /> </TD>
<TD><xsl:value-of select="LOCATION_ID"/>  </TD>
<TD> <xsl:value-of select="ISSUED_BY" /> </TD>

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
</xsl:template>
</xsl:stylesheet>

  